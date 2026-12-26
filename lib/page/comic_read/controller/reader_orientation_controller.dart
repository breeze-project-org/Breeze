import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:zephyr/util/device/responsive.dart';
import 'package:zephyr/main.dart';
import 'package:zephyr/util/platform/platform_compat.dart';

/// 管理应用默认方向及阅读页临时使用的屏幕方向。
///
/// Android 及 iOS 的平板/大屏设备不强制锁定竖屏，避免和小窗、分屏、折叠屏及系统的
/// `FIXED_ORIENTATION` 兼容模式冲突；手机端默认锁定竖屏，仅在阅读页按需切为横屏。
class ReaderOrientationController {
  static Future<void> _pendingRequest = Future<void>.value();
  static ReaderOrientationController? _activeController;
  static bool? _lastAppliedIsTablet;

  static const List<DeviceOrientation> _portraitOrientations = [
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ];

  static const List<DeviceOrientation> _landscapeOrientations = [
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ];

  ReaderOrientationController() {
    _activeController = this;
  }

  static bool get _isMobilePlatform =>
      !kIsWeb && (BreezePlatform.isAndroid || BreezePlatform.isIOS);

  /// 根据当前设备类型同步默认屏幕方向（非阅读页接管期间生效）。
  ///
  /// - 手机：锁定竖屏（`portraitUp` / `portraitDown`）
  /// - 平板/大屏：解除方向锁定（`[]` -> `SCREEN_ORIENTATION_UNSPECIFIED`）
  /// - 启动早期尺寸尚未就绪（`null`）：暂不下发方向限制，等待首帧或 `didChangeMetrics`
  static Future<void> syncAppOrientation() async {
    if (!_isMobilePlatform || _activeController != null) {
      return;
    }

    final isTablet = tryIsTabletDeviceWithoutContext();
    if (isTablet == null || _lastAppliedIsTablet == isTablet) {
      return;
    }

    _lastAppliedIsTablet = isTablet;
    final orientations = isTablet
        ? const <DeviceOrientation>[]
        : _portraitOrientations;
    await _enqueueOrientations(orientations);
  }

  /// 重置内部缓存状态（仅用于测试）。
  @visibleForTesting
  static void resetForTest() {
    _pendingRequest = Future<void>.value();
    _activeController = null;
    _lastAppliedIsTablet = null;
  }

  bool get _isSupportedPhone {
    if (!_isMobilePlatform) {
      return false;
    }

    return tryIsTabletDeviceWithoutContext() == false;
  }

  Future<void> setLandscape(bool enabled) async {
    if (!_isActive || !_isSupportedPhone) {
      return;
    }

    final orientations = enabled
        ? _landscapeOrientations
        : _portraitOrientations;
    await _enqueueOrientations(orientations);
  }

  Future<void> restorePortrait() async {
    if (!_isActive) {
      return;
    }

    await setLandscape(false);
    if (identical(_activeController, this)) {
      _activeController = null;
    }
    await syncAppOrientation();
  }

  bool get _isActive => identical(_activeController, this);

  static Future<void> _enqueueOrientations(
    List<DeviceOrientation> orientations,
  ) async {
    final previousRequest = _pendingRequest;
    final request = _applyAfter(previousRequest, orientations);
    _pendingRequest = request;
    await request;
  }

  static Future<void> _applyAfter(
    Future<void> previousRequest,
    List<DeviceOrientation> orientations,
  ) async {
    try {
      await previousRequest;
    } catch (e, st) {
      logger.e(e, stackTrace: st);
      // 一个方向请求失败时，后续请求仍然应该继续执行。
    }
    await SystemChrome.setPreferredOrientations(orientations);
  }
}
