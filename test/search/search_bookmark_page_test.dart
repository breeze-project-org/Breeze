import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zephyr/config/global/global_setting.dart';
import 'package:zephyr/cubit/plugin_registry_cubit.dart';
import 'package:zephyr/database/database.dart';
import 'package:zephyr/database/repositories/search_bookmark_repository.dart';
import 'package:zephyr/i18n/strings.g.dart';
import 'package:zephyr/main.dart' as app;
import 'package:zephyr/object_box/model.dart';
import 'package:zephyr/page/search_bookmark/view/search_bookmark_page.dart';
import 'package:zephyr/ui/ui.dart';

class _Bookmarks extends Fake implements SearchBookmarkRepository {
  @override
  Future<List<SearchBookmark>> getAll() async => [
    for (var i = 0; i < 18; i++)
      SearchBookmark(
        uniqueKey: 'source-$i:1',
        source: 'Example source $i',
        keyword: 'keyword',
        anchorComicId: '1',
        anchorTitle: 'Comic $i',
        anchorPage: 1,
        createdAt: DateTime.utc(2026),
        updatedAt: DateTime.utc(2026),
      ),
  ];
}

class _Database extends Fake implements Database {
  @override
  final SearchBookmarkRepository bookmarks = _Bookmarks();
}

class _Settings extends GlobalSettingCubit {
  @override
  void updateState(GlobalSettingState Function(GlobalSettingState) update) =>
      emit(update(state));
}

void main() {
  testWidgets('经典搜索书签筛选支持滚动到末尾并应用设置', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    app.database = _Database();
    final settings = _Settings();
    addTearDown(settings.close);
    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider<GlobalSettingCubit>.value(value: settings),
          BlocProvider<PluginRegistryCubit>(
            create: (_) => PluginRegistryCubit(),
          ),
        ],
        child: MaterialApp(
          theme: CalmTheme.classic(
            scheme: ColorScheme.fromSeed(seedColor: Colors.blue),
            textThemeTransform: (text) => text,
          ),
          home: const SearchBookmarkPage(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(t.searchBookmark.filter));
    await tester.pumpAndSettle();
    final probePages = find.widgetWithText(FilterChip, '5');
    await tester.ensureVisible(probePages);
    await tester.pumpAndSettle();
    await tester.tap(probePages);
    await tester.tap(find.text(t.common.apply));
    await tester.pumpAndSettle();
    expect(settings.state.searchBookmarkProbePages, 5);
  });
}
