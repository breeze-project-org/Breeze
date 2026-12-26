import 'dart:ui';

import 'package:material_ui/material_ui.dart';

/// 平板断点（Material Design 推荐的最小宽度 600dp）。
const double kTabletBreakpoint = 600.0;

/// 检查当前窗口布局是否为平板尺寸（随分屏/小窗动态变化，用于响应式 UI）。
bool isTablet(BuildContext context) {
  // 只订阅 size，避免键盘弹起（viewInsets 变化）触发全量 rebuild，见 flutter/flutter#163516
  final double shortestSide = MediaQuery.sizeOf(context).shortestSide;

  return shortestSide >= kTabletBreakpoint;
}

/// 在无 [BuildContext] 时判定当前物理设备是否为平板。
///
/// 优先使用物理显示器尺寸（[Display.size]），避免平板在小窗/分屏模式下被窗口尺寸误判为手机；
/// 当启动早期窗口与显示器尺寸均尚未就绪（为 `Size.zero`）时返回 `null`，调用方不应据此锁定竖屏。
bool? tryIsTabletDeviceWithoutContext() {
  final view = WidgetsBinding.instance.platformDispatcher.views.firstOrNull;
  if (view == null) return null;

  final display = view.display;
  if (!display.size.isEmpty && display.devicePixelRatio > 0) {
    final shortestSide = display.size.shortestSide / display.devicePixelRatio;
    return shortestSide >= kTabletBreakpoint;
  }

  if (!view.physicalSize.isEmpty && view.devicePixelRatio > 0) {
    final shortestSide = view.physicalSize.shortestSide / view.devicePixelRatio;
    return shortestSide >= kTabletBreakpoint;
  }

  return null;
}

/// 在 runApp 之前检查当前设备是否为平板。
bool isTabletWithOutContext() {
  return tryIsTabletDeviceWithoutContext() ?? false;
}

/// 在 runApp 之前检查当前是否为横屏。
bool isLandscapeWithOutContext() {
  final view = WidgetsBinding.instance.platformDispatcher.views.firstOrNull;
  if (view == null) return false;

  return view.physicalSize.width > view.physicalSize.height;
}
