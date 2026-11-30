import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zephyr/config/global/global_setting.dart';
import 'package:zephyr/page/comments/cubit/comments_cubit.dart';
import 'package:zephyr/page/comments/view/plugin_comments_scaffold.dart';
import 'package:zephyr/ui/ui.dart';

void main() {
  for (final classic in [true, false]) {
    testWidgets('评论栏底色延伸到屏幕边缘，输入框避开系统手势区和键盘（经典 $classic）', (tester) async {
      const safePadding = FakeViewPadding(top: 47, bottom: 34);
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 844);
      tester.view.viewPadding = safePadding;
      tester.view.padding = safePadding;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        BlocProvider(
          create: (_) => GlobalSettingCubit(),
          child: MaterialApp(
            theme: classic
                ? CalmTheme.classic(
                    scheme: ColorScheme.fromSeed(seedColor: Colors.blue),
                    textThemeTransform: (theme) => theme,
                  )
                : CalmTheme.build(brightness: Brightness.light),
            home: const PluginCommentsScaffold(
              from: '',
              comicId: 'test',
              comicTitle: 'Comments',
            ),
          ),
        ),
      );
      await tester.pump();
      // 不加载真实图源，直接呈现允许评论的离线状态。
      final cubit = tester
          .element(find.byType(CalmPageScaffold))
          .read<CommentsCubit>();
      cubit.emit(
        const CommentsViewState(canCommentComic: true, hasReachedMax: true),
      );
      await tester.pump();
      await tester.pump();
      final field = find.byType(CalmTextField);
      final bar = find
          .ancestor(
            of: field,
            matching: find.byWidgetPredicate(
              (w) =>
                  w is Container &&
                  w.decoration is BoxDecoration &&
                  (w.decoration! as BoxDecoration).border is Border,
            ),
          )
          .first;
      expect(tester.getBottomLeft(bar).dy, 844);
      expect(tester.getBottomLeft(field).dy, lessThanOrEqualTo(844 - 34));
      await tester.tap(field);
      await tester.enterText(find.byType(EditableText), 'draft');
      tester.view.viewInsets = const FakeViewPadding(bottom: 300);
      tester.view.padding = const FakeViewPadding(top: 47);
      await tester.pump();
      expect(tester.getBottomLeft(bar).dy, 544);
      expect(tester.getBottomLeft(field).dy, greaterThan(544 - 34));
      expect(
        tester.widget<EditableText>(find.byType(EditableText)).controller.text,
        'draft',
      );
    });
  }
}
