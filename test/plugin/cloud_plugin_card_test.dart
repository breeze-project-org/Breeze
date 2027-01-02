import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zephyr/i18n/strings.g.dart';
import 'package:zephyr/page/plugin_store/models/cloud_plugin_item.dart';
import 'package:zephyr/page/plugin_store/widgets/cloud_plugin_card.dart';
import 'package:zephyr/plugin/models/plugin_runtime_state.dart';

CloudPluginItem _buildCloudItem({String version = '1.2.0'}) {
  return CloudPluginItem(
    repo: 'owner/demo-plugin',
    manifest: CloudPluginManifest(
      name: 'Demo Plugin',
      uuid: 'demo-uuid-1',
      iconUrl: '',
      describe: 'A demo plugin',
      version: version,
      home: '',
      updateUrl: 'https://example.com/plugin.js',
      npmName: '',
      githubRepository: '',
    ),
  );
}

PluginRuntimeState _buildLocalState({
  required String version,
  bool isDeleted = false,
}) {
  final now = DateTime.utc(2026, 1, 1);
  return PluginRuntimeState(
    uuid: 'demo-uuid-1',
    version: version,
    isEnabled: true,
    isDeleted: isDeleted,
    debug: false,
    debugUrl: null,
    lastLoadSuccess: true,
    lastLoadError: null,
    sortOrder: 0,
    insertedAt: now,
    updatedAt: now,
    deletedAt: isDeleted ? now : null,
  );
}

void main() {
  setUp(() async {
    await LocaleSettings.setLocale(AppLocale.zhCn);
  });

  tearDown(LocaleSettings.useDeviceLocale);

  testWidgets('未安装时显示下载按钮', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CloudPluginCard(
            item: _buildCloudItem(version: '1.2.0'),
            installing: false,
            onOpenHome: (_) {},
            onInstall: () {},
          ),
        ),
      ),
    );

    expect(find.text(t.plugin.download), findsOneWidget);
    expect(find.text(t.plugin.downloadUpdate), findsNothing);
    expect(find.text(t.plugin.overwriteInstall), findsNothing);
    expect(find.text(t.plugin.installed), findsNothing);
    expect(find.text(t.plugin.updateAvailable), findsNothing);
  });

  testWidgets('云端版本高于本地版本时显示可更新徽章与下载更新按钮', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CloudPluginCard(
            item: _buildCloudItem(version: '1.2.0'),
            localState: _buildLocalState(version: '1.0.0'),
            installing: false,
            onOpenHome: (_) {},
            onInstall: () {},
          ),
        ),
      ),
    );

    expect(find.text(t.plugin.updateAvailable), findsOneWidget);
    expect(find.text(t.plugin.downloadUpdate), findsOneWidget);
    expect(find.text(t.plugin.overwriteInstall), findsNothing);
    expect(find.text(t.plugin.installed), findsNothing);
  });

  testWidgets('云端版本等于或低于本地版本时显示已安装徽章与覆盖安装按钮', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CloudPluginCard(
            item: _buildCloudItem(version: '1.2.0'),
            localState: _buildLocalState(version: '1.2.0'),
            installing: false,
            onOpenHome: (_) {},
            onInstall: () {},
          ),
        ),
      ),
    );

    expect(find.text(t.plugin.installed), findsOneWidget);
    expect(find.text(t.plugin.overwriteInstall), findsOneWidget);
    expect(find.text(t.plugin.downloadUpdate), findsNothing);
    expect(find.text(t.plugin.updateAvailable), findsNothing);
  });

  testWidgets('本地已删除时视为未安装', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CloudPluginCard(
            item: _buildCloudItem(version: '1.2.0'),
            localState: _buildLocalState(version: '1.0.0', isDeleted: true),
            installing: false,
            onOpenHome: (_) {},
            onInstall: () {},
          ),
        ),
      ),
    );

    expect(find.text(t.plugin.download), findsOneWidget);
    expect(find.text(t.plugin.downloadUpdate), findsNothing);
    expect(find.text(t.plugin.overwriteInstall), findsNothing);
  });
}
