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

  group('buildPluginSettingsBackupFileName', () {
    test('使用插件显示名称生成文件名并过滤非法字符', () {
      final name = buildPluginSettingsBackupFileName('哔咔/漫画:测试*');
      expect(name, startsWith('哔咔_漫画_测试_settings_'));
      expect(name, endsWith('.json'));
    });

    test('显示名称为空时回退到 fallbackName', () {
      final name = buildPluginSettingsBackupFileName(
        '   ',
        fallbackName: 'bika_runtime',
      );
      expect(name, startsWith('bika_runtime_settings_'));
      expect(name, endsWith('.json'));
    });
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

  testWidgets('插件管理卡片渲染设置备份与恢复入口并响应点击', (tester) async {
    var opened = 0;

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
            onOpenSettingsBackup: () async {
              opened++;
            },
            onOpenLoginPage: () async {},
            onOpenDetailPage: () async {},
            onCommitField: (_, _) async {},
            onRunAction: (_) async {},
          ),
        ),
      ),
    );

    final backupIcon = find.byIcon(Icons.import_export_rounded);
    expect(backupIcon, findsOneWidget);

    await tester.tap(backupIcon);
    expect(opened, 1);
  });
}
