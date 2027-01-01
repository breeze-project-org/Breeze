import 'package:auto_route/auto_route.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zephyr/i18n/strings.g.dart';
import 'package:zephyr/main.dart';
import 'package:zephyr/page/plugin_settings/method/plugin_settings_backup.dart';
import 'package:zephyr/page/plugin_settings/provider/plugin_settings_provider.dart';
import 'package:zephyr/page/plugin_settings/widgets/plugin_settings_sections.dart';
import 'package:zephyr/page/setting/common/setting_ui.dart';
import 'package:zephyr/widgets/toast.dart';

/// 插件设置备份与恢复页面（导出 / 导入插件存储的数据、ID 与版本号）。
@RoutePage()
class PluginSettingsBackupPage extends ConsumerStatefulWidget {
  const PluginSettingsBackupPage({
    super.key,
    required this.from,
    required this.pluginUuid,
    required this.pluginRuntimeName,
    required this.pluginDisplayName,
    required this.pluginVersion,
  });

  final String from;
  final String pluginUuid;
  final String pluginRuntimeName;
  final String pluginDisplayName;
  final String pluginVersion;

  @override
  ConsumerState<PluginSettingsBackupPage> createState() =>
      _PluginSettingsBackupPageState();
}

class _PluginSettingsBackupPageState
    extends ConsumerState<PluginSettingsBackupPage> {
  bool _busy = false;

  @override
  Widget build(BuildContext context) {
    return SettingPageShell(
      title: t.plugin.settingsBackup,
      subtitle: widget.pluginDisplayName,
      child: ListView(
        padding: kSettingPagePadding,
        children: [
          PluginSettingsSectionCard(
            title: t.plugin.settingsBackup,
            children: [
              PluginSettingsFieldRow(
                title: t.plugin.exportSettings,
                subtitle: t.plugin.exportSettingsSubtitle,
                icon: Icons.file_upload_outlined,
                onTap: _busy ? null : _exportSettings,
              ),
              PluginSettingsFieldRow(
                title: t.plugin.importSettings,
                subtitle: t.plugin.importSettingsSubtitle,
                icon: Icons.file_download_outlined,
                onTap: _busy ? null : _importSettings,
              ),
            ],
          ),
        ],
      ).withWindowsWheel(),
    );
  }

  Future<void> _exportSettings() async {
    setState(() => _busy = true);
    try {
      final storedData = await loadAllPluginStoredData(
        widget.pluginRuntimeName,
      );
      final payload = PluginSettingsBackupPayload(
        pluginId: widget.pluginUuid,
        pluginVersion: widget.pluginVersion.trim(),
        exportedAt: DateTime.now().toIso8601String(),
        data: storedData,
      );
      final fileName = buildPluginSettingsBackupFileName(
        widget.pluginDisplayName,
        fallbackName: widget.pluginRuntimeName,
      );
      final result = await savePluginSettingsBackupFile(
        payload,
        fileName: fileName,
      );
      if (!mounted) return;
      switch (result.status) {
        case PluginSettingsExportStatus.cancelled:
          return;
        case PluginSettingsExportStatus.browserDownload:
        case PluginSettingsExportStatus.shared:
          showSuccessToast(t.plugin.exportSettingsSuccess);
        case PluginSettingsExportStatus.saved:
          final savedPath = result.path;
          if (savedPath != null && savedPath.isNotEmpty) {
            showSuccessToast(t.plugin.exportSettingsSavedTo(path: savedPath));
          } else {
            showSuccessToast(t.plugin.exportSettingsSuccess);
          }
      }
    } catch (e, st) {
      logger.e('导出插件设置失败', error: e, stackTrace: st);
      if (mounted) {
        showErrorToast(t.plugin.exportSettingsFailed(error: e.toString()));
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  Future<void> _importSettings() async {
    setState(() => _busy = true);
    try {
      final jsonText = await pickPluginSettingsBackupText();
      if (jsonText == null || !mounted) {
        return;
      }

      final PluginSettingsBackupPayload payload;
      try {
        payload = PluginSettingsBackupPayload.parse(jsonText);
      } on FormatException catch (e) {
        logger.w('插件设置导入文件格式无效: $e');
        if (mounted) {
          showErrorToast(t.plugin.importSettingsInvalidFile);
        }
        return;
      }

      final currentVersion = widget.pluginVersion.trim();
      final idMismatch = payload.pluginId != widget.pluginUuid;
      final versionMismatch = payload.pluginVersion != currentVersion;

      final confirmed = await _confirmImportSettings(
        importedId: payload.pluginId,
        currentId: widget.pluginUuid,
        importedVersion: payload.pluginVersion,
        currentVersion: currentVersion,
        idMismatch: idMismatch,
        versionMismatch: versionMismatch,
      );
      if (confirmed != true || !mounted) {
        return;
      }

      await overwritePluginStoredData(widget.pluginRuntimeName, payload.data);
      await ref.read(pluginSettingsProvider(widget.from).notifier).load();
      if (mounted) {
        showSuccessToast(t.plugin.importSettingsSuccess);
      }
    } catch (e, st) {
      logger.e('导入插件设置失败', error: e, stackTrace: st);
      if (mounted) {
        showErrorToast(t.plugin.importSettingsFailed(error: e.toString()));
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  Future<bool?> _confirmImportSettings({
    required String importedId,
    required String currentId,
    required String importedVersion,
    required String currentVersion,
    required bool idMismatch,
    required bool versionMismatch,
  }) {
    final hasMismatch = idMismatch || versionMismatch;
    return showCalmDialog<bool>(
      context,
      title: t.plugin.importSettingsConfirmTitle,
      icon: hasMismatch
          ? Icons.warning_amber_rounded
          : Icons.file_download_outlined,
      tone: CalmTone.warning,
      bodyBuilder: (dialogContext) {
        final c = dialogContext.calm;
        final m = dialogContext.calmMetrics;
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              t.plugin.importSettingsOverwriteWarning,
              style: TextStyle(fontSize: m.body, color: c.text, height: 1.4),
            ),
            if (idMismatch) ...[
              const SizedBox(height: 10),
              Text(
                t.plugin.importSettingsIdMismatchWarning(
                  importedId: importedId,
                  currentId: currentId,
                ),
                style: TextStyle(
                  fontSize: m.caption,
                  color: c.warning,
                  height: 1.4,
                ),
              ),
            ],
            if (versionMismatch) ...[
              const SizedBox(height: 6),
              Text(
                t.plugin.importSettingsVersionMismatchWarning(
                  importedVersion: importedVersion.isEmpty
                      ? '-'
                      : importedVersion,
                  currentVersion: currentVersion.isEmpty ? '-' : currentVersion,
                ),
                style: TextStyle(
                  fontSize: m.caption,
                  color: c.warning,
                  height: 1.4,
                ),
              ),
            ],
          ],
        );
      },
      actionsBuilder: (dialogContext) => [
        CalmButton(
          label: t.common.cancel,
          variant: CalmButtonVariant.ghost,
          onPressed: () => Navigator.of(dialogContext).pop(false),
        ),
        CalmButton(
          label: t.common.confirm,
          variant: CalmButtonVariant.primary,
          onPressed: () => Navigator.of(dialogContext).pop(true),
        ),
      ],
    );
  }
}
