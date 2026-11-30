import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zephyr/config/global/global_setting.dart';
import 'package:zephyr/config/router/router.gr.dart';
import 'package:zephyr/i18n/i18n_helper.dart';
import 'package:zephyr/i18n/strings.g.dart';
import 'package:zephyr/page/comic_read/widgets/settings/reader_settings_sheet.dart';
import 'package:zephyr/page/setting/common/setting_ui.dart';
import 'package:zephyr/page/setting/real_sr/service/real_sr_super_resolution.dart';
import 'package:zephyr/util/ohos/platform.dart';

@RoutePage()
class GlobalSettingPage extends StatefulWidget {
  const GlobalSettingPage({super.key});

  @override
  State<GlobalSettingPage> createState() => _GlobalSettingPageState();
}

class _GlobalSettingPageState extends State<GlobalSettingPage> {
  late final Future<bool> _realSrAvailable;

  @override
  void initState() {
    super.initState();
    // OHOS 暂无 ncnn/Vulkan 超分后端，直接隐藏入口。
    _realSrAvailable = isOhos
        ? Future<bool>.value(false)
        : RealSrSuperResolution.isDeviceSupported;
  }

  Future<void> _openSubPage(PageRouteInfo route) async {
    await context.pushRoute(route);
    if (mounted) setState(() {});
  }

  String _themeLabel(ThemeMode mode) {
    return switch (mode) {
      ThemeMode.system => t.common.followSystem,
      ThemeMode.light => t.common.lightMode,
      ThemeMode.dark => t.common.darkMode,
    };
  }

  String _languageLabel(GlobalSettingState state) {
    if (state.localeFollowsSystem) return t.settings.followSystemLanguage;
    for (final appLocale in AppLocale.values) {
      if (I18nHelper.toFlutterLocale(appLocale) == state.locale) {
        return I18nHelper.displayName(appLocale);
      }
    }
    return state.locale.toLanguageTag();
  }

  /// 把若干入口行塞进一张零内边距 CalmCard，行间用细分割线。
  Widget _categoryCard(List<Widget> tiles) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: settingCardGroup(tiles),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<GlobalSettingCubit>().state;

    final classic = context.calm.isClassic;
    final appearance = settingCategoryTile(
      icon: Icons.palette_outlined,
      title: t.settings.appearance,
      subtitle: '${_languageLabel(state)} · ${_themeLabel(state.themeMode)}',
      onTap: () => _openSubPage(const AppearanceSettingRoute()),
    );
    final reader = settingCategoryTile(
      icon: Icons.menu_book_outlined,
      title: t.reader.settings,
      subtitle: '${t.reader.readingMode} · ${t.reader.doubleTapAction}',
      onTap: () => showReaderSettingsSheet(context),
    );
    final upscale = settingCategoryTile(
      icon: Icons.auto_fix_high_outlined,
      title: t.settings.realSr,
      subtitle: '${t.realSr.autoUpscale} · ${t.realSr.modelManagementSection}',
      onTap: () => _openSubPage(const RealSrSettingRoute()),
    );
    final eink = settingCategoryTile(
      icon: Icons.tablet_mac_outlined,
      title: t.settings.eink,
      subtitle: state.eInkSetting.enabled
          ? '${t.settings.einkEnabled} · ${state.eInkSetting.refreshMode.label}'
          : t.settings.einkSubtitle,
      onTap: () => _openSubPage(const EInkSettingRoute()),
    );
    final bookshelf = settingCategoryTile(
      icon: Icons.collections_bookmark_outlined,
      title: t.settings.bookshelf,
      subtitle: t.settings.bookshelfSubtitle,
      onTap: () => _openSubPage(const BookshelfSettingRoute()),
    );
    final behavior = settingCategoryTile(
      icon: Icons.settings_outlined,
      title: t.settings.appBehavior,
      subtitle: '${t.settings.splashPage} · ${t.settings.appLock}',
      onTap: () => _openSubPage(const AppBehaviorSettingRoute()),
    );
    final network = settingCategoryTile(
      icon: Icons.tune_outlined,
      title: t.settings.contentAndNetwork,
      subtitle: '${t.settings.maskedKeywords} · ${t.settings.proxy}',
      onTap: () => _openSubPage(const ContentNetworkSettingRoute()),
    );
    final storage = settingCategoryTile(
      icon: Icons.storage_outlined,
      title: t.settings.storage,
      subtitle: '${t.settings.cache} · ${t.settings.dataBackup}',
      onTap: () => _openSubPage(const StorageSettingRoute()),
    );
    final debug = settingCategoryTile(
      icon: Icons.bug_report_outlined,
      title: t.settings.debug,
      subtitle: '${t.settings.logAddress} · ${t.settings.memoryDebug}',
      onTap: () => _openSubPage(const DebugSettingRoute()),
    );

    return SettingPageShell(
      title: t.settings.globalTitle,
      child: FutureBuilder<bool>(
        future: _realSrAvailable,
        builder: (context, snapshot) {
          final supportsUpscale = snapshot.data == true;
          if (classic) {
            final entries = [
              appearance,
              reader,
              network,
              behavior,
              eink,
              bookshelf,
              storage,
              if (supportsUpscale) upscale,
              debug,
            ];
            return ListView.separated(
              itemCount: entries.length,
              itemBuilder: (_, index) => entries[index],
              separatorBuilder: (_, _) =>
                  const Divider(height: 1, thickness: 0.3),
            );
          }
          return ListView(
            padding: kSettingPagePadding,
            children: [
              settingSectionTitle(
                context,
                t.settings.sectionDisplayAndReading,
                icon: Icons.palette_outlined,
              ),
              _categoryCard([
                appearance,
                reader,
                if (supportsUpscale) upscale,
                eink,
              ]),
              settingSectionTitle(
                context,
                t.settings.sectionGeneralAndNetwork,
                icon: Icons.tune_outlined,
              ),
              _categoryCard([bookshelf, behavior, network]),
              settingSectionTitle(
                context,
                t.settings.sectionDataAndStorage,
                icon: Icons.storage_outlined,
              ),
              _categoryCard([storage]),
              settingSectionTitle(
                context,
                t.settings.sectionAdvanced,
                icon: Icons.bug_report_outlined,
              ),
              _categoryCard([debug]),
              const SizedBox(height: 32),
            ],
          );
        },
      ),
    );
  }
}
