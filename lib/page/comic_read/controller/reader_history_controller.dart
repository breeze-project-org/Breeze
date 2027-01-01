import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zephyr/config/global/global_setting.dart';
import 'package:zephyr/page/comic_read/model/normal_comic_ep_info.dart';
import 'package:zephyr/page/comic_read/provider/reader_interaction_providers.dart';
import 'package:zephyr/page/comic_read/provider/reader_seamless_provider.dart';
import 'package:zephyr/page/comic_read/widgets/layout/read_layout.dart';
import 'package:zephyr/service/reader/reader_history_service.dart';

/// 阅读器历史记录控制器。
///
/// 封装历史服务调用、状态文本同步与历史位置恢复。
/// 所有数据库与 worker isolate 副作用均已下沉到 [ReaderHistoryService]。
class ReaderHistoryController {
  ReaderHistoryController({
    required this.comicId,
    required this.order,
    required this.from,
    required this.comicInfo,
    required this.onHistorySummaryChanged,
    required this.readEffectiveSetting,
    required this.getStoredPageIndex,
    required this.getCurrentChapterOrder,
    required this.getEpInfo,
    required this.isHistoryEntry,
    required this.jumpToGlobalSlot,
  });

  final String comicId;
  final int order;
  final String from;
  final dynamic comicInfo;
  final void Function(String)? onHistorySummaryChanged;

  /// 有效阅读设置（全局 + 本漫覆盖），由阅读页构造闭包注入。
  ///
  /// 周期性落盘的回调可能在 widget 卸载后仍被触发一次，这里不持有
  /// `WidgetRef` / `BuildContext`，闭包内部走进程级单例，始终有效。
  final ReadSettingState Function() readEffectiveSetting;
  final int Function() getStoredPageIndex;
  final int Function() getCurrentChapterOrder;
  final NormalComicEpInfo Function() getEpInfo;
  final bool Function() isHistoryEntry;
  final Future<void> Function(int target) jumpToGlobalSlot;

  final _service = ReaderHistoryService.instance;
  StreamSubscription<String>? _statusSubscription;
  bool isSkipped = false;
  bool _historyLoadCompleted = false;
  bool _isHandlingHistoryScroll = false;

  Future<void> init() async {
    await _service.loadHistory(
      source: from,
      comicId: comicId,
      comicInfo: comicInfo,
    );
    _historyLoadCompleted = true;
    _statusSubscription = _service.statusStream.listen((status) {
      onHistorySummaryChanged?.call(status);
    });
  }

  void markLoaded() {
    _service.markLoaded();
    _service.startPeriodicSave(
      () => HistorySnapshot(
        pageIndex: getStoredPageIndex(),
        chapterOrder: getCurrentChapterOrder(),
        epInfo: getEpInfo(),
      ),
    );
    _service.markCurrentChapterRead();
  }

  void stop() {
    _statusSubscription?.cancel();
    _service.stop();
  }

  int getHistoryPageIndex() => _service.lastPageIndex;

  /// 同步解析进入阅读器时应定位到的初始全局槽位（历史位置或默认起始位置）。
  ///
  /// 若无需跳转（保持第 0 槽）或数据尚未就绪，返回 `null`。
  int? resolveInitialTargetGlobalSlot(WidgetRef ref) {
    if (isSkipped) return null;
    if (ref.read(readerProgressProvider).currentSlot > 0) return null;

    final readSetting = readEffectiveSetting();
    final seamless = ref.read(readerSeamlessProvider.notifier);
    final totalSlots = ref.read(readerTotalSlotsProvider);
    if (totalSlots <= 0) return null;

    final historyIndex = getHistoryPageIndex();
    final shouldScrollHistory = isHistoryEntry() && (historyIndex - 1 != 0);

    if (!shouldScrollHistory) {
      if (isHistoryEntry() || !seamless.isSeamlessEnabled) return null;
      final targetIndex = seamless
          .resolveEntryDefaultGlobalSlot(readSetting)
          .clamp(0, totalSlots - 1);
      return targetIndex == 0 ? null : targetIndex;
    }

    final enableDoublePage = readSetting.doublePageMode;
    var targetIndex = getSlotIndexFromStoredHistoryPage(
      storedHistoryPage: historyIndex,
      enableDoublePage: enableDoublePage,
      insertLeadingBlank:
          enableDoublePage && readSetting.doublePageLeadingBlank,
    );
    if (seamless.isSeamlessEnabled) {
      targetIndex = seamless.resolveHistoryGlobalSlot(targetIndex, readSetting);
    }
    return targetIndex.clamp(0, totalSlots - 1);
  }

  /// 章节成功加载后恢复历史阅读位置，仅执行一次。
  Future<void> handleHistoryScroll({
    required WidgetRef ref,
    required bool Function() isMounted,
    int? precomputedTargetSlot,
  }) async {
    if (isSkipped || _isHandlingHistoryScroll || !isMounted()) return;

    final targetIndex =
        precomputedTargetSlot ?? resolveInitialTargetGlobalSlot(ref);
    if (targetIndex == null) {
      if (_historyLoadCompleted || !isHistoryEntry()) {
        isSkipped = true;
      }
      return;
    }

    _isHandlingHistoryScroll = true;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      try {
        // 延迟到下一事件循环，确保列表/分页容器完成首次布局。
        await Future.delayed(Duration.zero);
        if (!isMounted()) return;
        await jumpToGlobalSlot(targetIndex);
        isSkipped = true;
      } finally {
        _isHandlingHistoryScroll = false;
      }
    });
  }
}
