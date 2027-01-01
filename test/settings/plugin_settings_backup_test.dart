import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zephyr/i18n/strings.g.dart';
import 'package:zephyr/page/plugin_settings/method/plugin_settings_backup.dart';
import 'package:zephyr/page/plugin_settings/provider/plugin_settings_provider.dart';
import 'package:zephyr/page/plugin_settings/widgets/plugin_settings_content.dart';

void main() {
  setUpAll(() async {
    await LocaleSettings.setLocale(AppLocale.zhCn);
  });

  group('PluginSettingsBackupPayload', () {
    test('序列化与反序列化保留 pluginId、pluginVersion 和 data', () {
      const payload = PluginSettingsBackupPayload(
        pluginId: 'plugin-uuid-123',
        pluginVersion: '1.2.3',
        exportedAt: '2027-01-01T00:00:00.000Z',
        data: <String, dynamic>{
          'token': 'abc',
          'autoLogin': true,
          'nested': <String, dynamic>{'count': 2},
        },
      );

      final parsed = PluginSettingsBackupPayload.parse(payload.toJsonString());
      expect(parsed.pluginId, 'plugin-uuid-123');
      expect(parsed.pluginVersion, '1.2.3');
      expect(parsed.data, payload.data);
    });

    test('缺少必要字段或格式错误时抛出 FormatException', () {
      expect(
        () => PluginSettingsBackupPayload.parse('[]'),
        throwsFormatException,
      );
      expect(
        () => PluginSettingsBackupPayload.parse(
          '{"pluginId":"","pluginVersion":"1.0","data":{}}',
        ),
        throwsFormatException,
      );
      expect(
        () => PluginSettingsBackupPayload.parse(
          '{"pluginId":"id","data":{}}',
        ),
        throwsFormatException,
      );
      expect(
        () => PluginSettingsBackupPayload.parse(
          '{"pluginId":"id","pluginVersion":"1.0","data":[]}',
        ),
        throwsFormatException,
      );
    });
  });

  testWidgets('插件管理卡片渲染导出设置与导入设置并响应点击', (tester) async {
    var exported = 0;
    var imported = 0;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PluginSettingsContent(
            from: 'test',
            pluginRuntimeName: 'Test',
            state: const PluginSettingsState(loading: false),
            debugEnabled: false,
            debugUrl: '',
            deleted: false,
            pluginVersion: '1.0',
            onUpdateDebugConfig: ({required enabled, required url}) async {},
            onConfirmDeletePlugin: () async {},
            onUpdatePlugin: () async {},
            onExportSettings: () async {
              exported++;
            },
            onImportSettings: () async {
              imported++;
            },
            onOpenLoginPage: () async {},
            onOpenDetailPage: () async {},
            onCommitField: (_, _) async {},
            onRunAction: (_) async {},
          ),
        ),
      ),
    );

    final exportIcon = find.byIcon(Icons.file_upload_outlined);
    final importIcon = find.byIcon(Icons.file_download_outlined);
    expect(exportIcon, findsOneWidget);
    expect(importIcon, findsOneWidget);

    await tester.tap(exportIcon);
    await tester.tap(importIcon);
    expect(exported, 1);
    expect(imported, 1);
  });
}
