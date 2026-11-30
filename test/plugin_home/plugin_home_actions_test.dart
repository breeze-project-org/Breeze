import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zephyr/config/global/global_setting.dart';
import 'package:zephyr/cubit/plugin_registry_cubit.dart';
import 'package:zephyr/i18n/strings.g.dart';
import 'package:zephyr/page/plugin_home/cubit/plugin_home_cubit.dart';
import 'package:zephyr/page/plugin_home/plugin_home_bundle.dart';
import 'package:zephyr/page/plugin_home/view/plugin_home_scaffold.dart';
import 'package:zephyr/ui/ui.dart';

class _Home extends PluginHomeCubit {
  _Home(PluginRegistryCubit registry)
    : super(
        registry: registry,
        bundleFnPath: 'home',
        capabilityFlag: 'haveHome',
        readMemory: () async => null,
        writeMemory: (_) async {},
      );

  int loads = 0;

  @override
  Future<void> load() async {
    loads++;
    emit(
      PluginHomeState(
        pluginId: 'first',
        loading: false,
        candidates: const ['first', 'second'],
        bundle: const PluginHomeBundle(
          pluginId: 'first',
          tabs: [
            PluginHomeTab(id: 'updates', title: 'Updates'),
            PluginHomeTab(id: 'rank', title: 'Rank'),
          ],
        ),
      ),
    );
  }

  @override
  Future<void> switchPlugin(String pluginId) async =>
      emit(state.copyWith(pluginId: pluginId));
}

void main() {
  for (final classic in [true, false]) {
    testWidgets('插件首页保留刷新和滑动切源，经典模式 $classic', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 844);
      addTearDown(tester.view.reset);
      final registry = PluginRegistryCubit();
      addTearDown(registry.close);
      final home = _Home(registry);
      await tester.pumpWidget(
        MultiBlocProvider(
          providers: [
            BlocProvider<PluginRegistryCubit>.value(value: registry),
            BlocProvider<GlobalSettingCubit>(
              create: (_) => GlobalSettingCubit(),
            ),
          ],
          child: MaterialApp(
            theme: classic
                ? CalmTheme.classic(
                    scheme: ColorScheme.fromSeed(seedColor: Colors.blue),
                    textThemeTransform: (t) => t,
                  )
                : CalmTheme.build(brightness: Brightness.light),
            home: PluginHomeScaffold(
              pageTitle: 'Home',
              selectorTitle: 'Sources',
              createCubit: () => home,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Rank'), findsOneWidget);
      expect(find.byTooltip(t.discover.search), findsOneWidget);
      await tester.tap(find.byTooltip(t.common.refresh));
      await tester.pumpAndSettle();
      expect(home.loads, 2);
      await tester.drag(find.byTooltip('Sources'), const Offset(-80, 0));
      await tester.pumpAndSettle();
      expect(home.state.pluginId, 'second');
    });
  }
}
