import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:file_selector/file_selector.dart';
import 'package:path/path.dart' as p;
import 'package:zephyr/database/plugin_config.dart';
import 'package:zephyr/main.dart';
import 'package:zephyr/object_box/model.dart';
import 'package:zephyr/util/file/web_file_download.dart';
import 'package:zephyr/util/json/json_value.dart';
import 'package:zephyr/util/ohos/file_bridge.dart';
import 'package:zephyr/util/ohos/platform.dart';
import 'package:zephyr/util/platform/platform_compat.dart';
import 'package:zephyr/util/storage/get_path.dart';

const XTypeGroup kPluginSettingsTypeGroup = XTypeGroup(
  label: 'json',
  extensions: <String>['json'],
  mimeTypes: <String>['application/json'],
  uniformTypeIdentifiers: <String>['public.json'],
);

/// 导出的插件设置备份数据。
class PluginSettingsBackupPayload {
  const PluginSettingsBackupPayload({
    required this.pluginId,
    required this.pluginVersion,
    required this.data,
    this.exportedAt,
  });

  final String pluginId;
  final String pluginVersion;
  final Map<String, dynamic> data;
  final String? exportedAt;

  Map<String, dynamic> toJson() => <String, dynamic>{
    'pluginId': pluginId,
    'pluginVersion': pluginVersion,
    if (exportedAt != null) 'exportedAt': exportedAt,
    'data': data,
  };

  String toJsonString() => const JsonEncoder.withIndent('  ').convert(toJson());

  /// 解析并校验导出的插件设置 JSON。
  static PluginSettingsBackupPayload parse(String jsonText) {
    final decoded = jsonDecode(jsonText);
    if (decoded is! Map) {
      throw const FormatException('Backup root must be a JSON object');
    }
    final map = Map<String, dynamic>.from(decoded);
    final pluginId = map['pluginId'];
    final pluginVersion = map['pluginVersion'];
    final rawData = map['data'];
    if (pluginId is! String || pluginId.trim().isEmpty) {
      throw const FormatException('Missing or invalid pluginId');
    }
    if (pluginVersion is! String) {
      throw const FormatException('Missing or invalid pluginVersion');
    }
    if (rawData is! Map) {
      throw const FormatException('Missing or invalid data object');
    }
    return PluginSettingsBackupPayload(
      pluginId: pluginId.trim(),
      pluginVersion: pluginVersion.trim(),
      data: Map<String, dynamic>.from(rawData),
      exportedAt: map['exportedAt']?.toString(),
    );
  }
}

/// 导出结果。
enum PluginSettingsExportStatus { browserDownload, saved, shared, cancelled }

class PluginSettingsExportResult {
  const PluginSettingsExportResult._(this.status, [this.path]);

  const PluginSettingsExportResult.browserDownload()
    : this._(PluginSettingsExportStatus.browserDownload);

  const PluginSettingsExportResult.saved(String path)
    : this._(PluginSettingsExportStatus.saved, path);

  const PluginSettingsExportResult.shared()
    : this._(PluginSettingsExportStatus.shared);

  const PluginSettingsExportResult.cancelled()
    : this._(PluginSettingsExportStatus.cancelled);

  final PluginSettingsExportStatus status;
  final String? path;
}

/// 读取插件存储的全部配置数据。
Future<Map<String, dynamic>> loadAllPluginStoredData(
  String pluginRuntimeName,
) async {
  final raw = await loadPluginConfigValueJson(pluginRuntimeName, '', '{}');
  final envelope = asJsonMap(jsonDecode(raw));
  return asJsonMap(envelope['value']);
}

/// 用导入的数据完全覆盖插件存储的数据。
Future<void> overwritePluginStoredData(
  String pluginRuntimeName,
  Map<String, dynamic> data,
) async {
  await database.plugins.removeConfigByName(pluginRuntimeName);
  await database.plugins.putConfig(
    PluginConfig(name: pluginRuntimeName, config: jsonEncode(data)),
  );
}

String buildPluginSettingsBackupFileName(
  String pluginDisplayName, {
  String fallbackName = 'plugin',
}) {
  final raw = pluginDisplayName.trim().isNotEmpty
      ? pluginDisplayName.trim()
      : fallbackName.trim();
  final sanitized = raw
      .replaceAll(RegExp(r'[<>:"/\\|?*\x00-\x1f]+'), '_')
      .replaceAll(RegExp(r'^_+|_+$'), '');
  final prefix = sanitized.isEmpty ? 'plugin' : sanitized;
  final timestamp = DateTime.now().millisecondsSinceEpoch;
  return '${prefix}_settings_$timestamp.json';
}

/// 将插件设置备份保存到用户选择的位置（各平台适配）。
Future<PluginSettingsExportResult> savePluginSettingsBackupFile(
  PluginSettingsBackupPayload payload, {
  required String fileName,
}) async {
  final bytes = Uint8List.fromList(utf8.encode(payload.toJsonString()));

  if (isWeb) {
    final started = downloadBytesInBrowser(
      bytes,
      fileName,
      mimeType: 'application/json',
    );
    return started
        ? const PluginSettingsExportResult.browserDownload()
        : const PluginSettingsExportResult.cancelled();
  }

  if (isOhos) {
    final tempDir = await getCachePath();
    final tempPath = p.join(tempDir, fileName);
    await File(tempPath).writeAsBytes(bytes, flush: true);
    try {
      final saved = await saveOhosFileToPicker(
        tempPath,
        suggestedName: fileName,
      );
      return saved
          ? PluginSettingsExportResult.saved(fileName)
          : const PluginSettingsExportResult.cancelled();
    } finally {
      try {
        await File(tempPath).delete();
      } catch (_) {}
    }
  }

  if (BreezePlatform.isIOS) {
    final target = p.join(await getDownloadPath(), fileName);
    await File(target).writeAsBytes(bytes, flush: true);
    await openFileWithSystem(target, type: 'application/json');
    return const PluginSettingsExportResult.shared();
  }

  String? path;
  try {
    final location = await getSaveLocation(
      suggestedName: fileName,
      acceptedTypeGroups: const <XTypeGroup>[kPluginSettingsTypeGroup],
    );
    if (location == null) {
      return const PluginSettingsExportResult.cancelled();
    }
    path = location.path;
  } on UnimplementedError {
    path = null;
  }

  final target = path ?? p.join(await getDownloadPath(), fileName);
  await File(target).writeAsBytes(bytes, flush: true);
  return PluginSettingsExportResult.saved(target);
}

/// 让用户选择一个插件设置备份 JSON 文件并读取文本内容；取消返回 null。
Future<String?> pickPluginSettingsBackupText() async {
  if (isOhos) {
    final path = await pickOhosFile(suffixes: const <String>['json']);
    if (path == null) return null;
    return File(path).readAsString();
  }

  final file = await openFile(
    acceptedTypeGroups: const <XTypeGroup>[kPluginSettingsTypeGroup],
  );
  if (file == null) return null;
  final bytes = isWeb
      ? await file.readAsBytes()
      : await File(file.path).readAsBytes();
  return utf8.decode(bytes);
}
