import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:zephyr/util/device/responsive.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('tryIsTabletDeviceWithoutContext', () {
    testWidgets('returns true for tablet display even in narrow floating window', (
      tester,
    ) async {
      final view = tester.view;
      addTearDown(() {
        view.display.reset();
        view.reset();
      });

      // 小米平板 7 Ultra：3200x2136 @ 360dpi (dpr = 2.25 -> shortestSide = 949.33dp)
      view.devicePixelRatio = 2.25;
      view.display.size = const Size(3200, 2136);
      view.display.devicePixelRatio = 2.25;
      // 模拟小窗模式：窗口短边 < 600dp
      view.physicalSize = const Size(900, 1600);

      expect(tryIsTabletDeviceWithoutContext(), isTrue);
      expect(isTabletWithOutContext(), isTrue);
    });

    testWidgets('returns false for phone display', (tester) async {
      final view = tester.view;
      addTearDown(() {
        view.display.reset();
        view.reset();
      });

      view.devicePixelRatio = 3.0;
      view.display.size = const Size(1080, 2400);
      view.display.devicePixelRatio = 3.0;
      view.physicalSize = const Size(1080, 2400);

      expect(tryIsTabletDeviceWithoutContext(), isFalse);
      expect(isTabletWithOutContext(), isFalse);
    });

    testWidgets('returns null when display and physical sizes are zero', (
      tester,
    ) async {
      final view = tester.view;
      addTearDown(() {
        view.display.reset();
        view.reset();
      });

      view.devicePixelRatio = 2.0;
      view.display.size = Size.zero;
      view.physicalSize = Size.zero;

      expect(tryIsTabletDeviceWithoutContext(), isNull);
      expect(isTabletWithOutContext(), isFalse);
    });
  });
}
