import 'package:auto_route/auto_route.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zephyr/config/router/router.gr.dart';
import 'package:zephyr/i18n/strings.g.dart';
import 'package:zephyr/page/comments/model/model.dart';
import 'package:zephyr/page/comments/provider/comments_provider.dart';
import 'package:zephyr/provider/global_setting_provider.dart';
import 'package:zephyr/type/enum.dart';
import 'package:zephyr/type/pipe.dart';
import 'package:zephyr/ui/ui.dart';
import 'package:zephyr/util/text/chinese_convert.dart';
import 'package:zephyr/widgets/error_view.dart';
import 'package:zephyr/provider/picture_provider.dart';
import 'package:zephyr/util/io/local_image.dart';

@RoutePage(name: 'PluginCommentsScaffoldRoute')
class PluginCommentsScaffold extends ConsumerStatefulWidget {
  const PluginCommentsScaffold({
    super.key,
    required this.from,
    required this.comicId,
    required this.comicTitle,
  });

  final String from;
  final String comicId;
  final String comicTitle;

  @override
  ConsumerState<PluginCommentsScaffold> createState() =>
      _PluginCommentsScaffoldState();
}

class _PluginCommentsScaffoldState
    extends ConsumerState<PluginCommentsScaffold> {
  final ScrollController _scrollController = CalmScrollController();
  final TextEditingController _composeController = TextEditingController();

  CommentsProvider get _commentsProvider =>
      commentsProvider(from: widget.from, comicId: widget.comicId);

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _composeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = _commentsProvider;
    ref.listen<CommentsViewState>(provider, (previous, next) {
      if (previous?.noticeId != next.noticeId &&
          next.noticeMessage.trim().isNotEmpty) {
        CalmToast.show(
          context,
          title: next.noticeMessage,
          tone: next.noticeMessage == t.comments.postSuccess
              ? CalmTone.success
              : CalmTone.danger,
        );
      }
    });

    final state = ref.watch(
      provider.select(
        (s) => (
          loading: s.loading,
          posting: s.posting,
          canCommentComic: s.canCommentComic,
          canCommentReply: s.canCommentReply,
          error: s.error,
          topItems: s.topItems,
          items: s.items,
          hasReachedMax: s.hasReachedMax,
          loadingMore: s.loadingMore,
        ),
      ),
    );
    final notifier = ref.read(provider.notifier);
    final isLeftHand = ref.watch(
      globalSettingNotifierProvider.select(
        (state) => state.leftHandModeEnabled,
      ),
    );

    return CalmPageScaffold(
      title: widget.comicTitle,
      maxContentWidth: 768,
      bottomSafeArea: false,
      actions: [
        CalmIconButton(
          icon: Icons.refresh_rounded,
          tooltip: t.comments.retry,
          onPressed: state.loading ? null : notifier.loadInitial,
        ),
      ],
      body: Column(
        children: [
          if (state.posting) const CalmProgressBar(height: 2),
          Expanded(
            child: _buildBody(
              loading: state.loading,
              error: state.error,
              topItems: state.topItems,
              items: state.items,
              hasReachedMax: state.hasReachedMax,
              loadingMore: state.loadingMore,
              canCommentComic: state.canCommentComic,
              canCommentReply: state.canCommentReply,
              posting: state.posting,
              notifier: notifier,
            ),
          ),
          if (state.canCommentComic)
            _buildComposer(
              posting: state.posting,
              notifier: notifier,
              isLeftHand: isLeftHand,
            ),
        ],
      ),
    );
  }

  Widget _buildBody({
    required bool loading,
    required String? error,
    required List<CommentItem> topItems,
    required List<CommentItem> items,
    required bool hasReachedMax,
    required bool loadingMore,
    required bool canCommentComic,
    required bool canCommentReply,
    required bool posting,
    required Comments notifier,
  }) {
    if (loading) {
      return const Center(child: CalmLoading(size: 22));
    }
    if (error != null && topItems.isEmpty && items.isEmpty) {
      return Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: ErrorView(
              errorMessage: error,
              onRetry: notifier.loadInitial,
            ),
          ),
        ),
      );
    }

    final merged = <CommentItem>[...topItems, ...items];
    // 屏蔽词可能把当前页全部过滤掉；只要还有下一页就保留“加载更多”。
    if (merged.isEmpty && hasReachedMax) {
      return Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: CalmEmptyState(
              icon: Icons.forum_outlined,
              title: t.comments.noComments,
            ),
          ),
        ),
      );
    }

    return ListView.builder(
      controller: _scrollController,
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(
        12,
        12,
        12,
        12 + (canCommentComic ? 0 : MediaQuery.paddingOf(context).bottom),
      ),
      itemCount: merged.length + 1,
      itemBuilder: (context, index) {
        if (index >= merged.length) {
          return _buildFooter(
            loadingMore: loadingMore,
            hasReachedMax: hasReachedMax,
            notifier: notifier,
          );
        }
        final item = merged[index];
        return KeyedSubtree(
          key: ValueKey(
            'comment_${item.id}_${index}_${item.avatarUrl}_${item.avatarPath}',
          ),
          child: Consumer(
            builder: (context, itemRef, _) {
              final slice = itemRef.watch(
                commentRepliesSliceProvider(
                  from: widget.from,
                  comicId: widget.comicId,
                  commentId: item.id,
                ),
              );
              return _buildCommentCell(
                item,
                notifier: notifier,
                canCommentReply: canCommentReply,
                posting: posting,
                isReply: false,
                keySeed: '$index',
                slice: slice,
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildFooter({
    required bool loadingMore,
    required bool hasReachedMax,
    required Comments notifier,
  }) {
    if (loadingMore) {
      return const CalmBottomLoader(status: CalmBottomLoaderStatus.loading);
    }
    if (hasReachedMax) {
      return const CalmBottomLoader(status: CalmBottomLoaderStatus.noMore);
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Center(
        child: CalmButton(
          label: t.comments.loadMore,
          icon: Icons.expand_more_rounded,
          variant: CalmButtonVariant.ghost,
          size: CalmButtonSize.sm,
          onPressed: notifier.loadMore,
        ),
      ),
    );
  }

  Widget _buildCommentCell(
    CommentItem item, {
    required Comments notifier,
    required bool canCommentReply,
    required bool posting,
    required bool isReply,
    required String keySeed,
    ({
      bool expanded,
      bool loading,
      bool hasReachedMax,
      List<CommentItem> replies,
    })?
    slice,
  }) {
    final c = context.calm;
    final m = context.calmMetrics;
    final canExpand = item.replyCount > 0 || item.replies.isNotEmpty;
    final replies = slice?.replies ?? const <CommentItem>[];
    final isExpanded = slice?.expanded ?? false;
    final loadingReplies = slice?.loading ?? false;
    final hasReachedMaxReplies = slice?.hasReachedMax ?? false;

    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildAvatar(item, isReply: isReply),
            SizedBox(width: isReply ? 8 : 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.authorName.let(convertChineseForDisplay),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: isReply ? m.bodyCompact : m.bodyLarge,
                      fontWeight: FontWeight.w600,
                      color: c.accent,
                      height: 1.2,
                    ),
                  ),
                  if (item.createdAt.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      item.createdAt,
                      style: TextStyle(
                        fontSize: m.micro,
                        color: c.text3,
                        height: 1.2,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ],
                  const SizedBox(height: 6),
                  SelectableText(
                    item.content.let(convertChineseForDisplay),
                    style: TextStyle(
                      fontSize: isReply ? m.bodyCompact : m.bodyLarge,
                      color: c.text,
                      height: 1.55,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      if (!isReply && canExpand)
                        CalmButton(
                          label: isExpanded
                              ? t.comments.collapseReplies
                              : t.comments.replyCount(count: item.replyCount),
                          variant: CalmButtonVariant.ghost,
                          size: CalmButtonSize.xs,
                          trailingIcon: isExpanded
                              ? Icons.keyboard_arrow_up_rounded
                              : Icons.keyboard_arrow_down_rounded,
                          onPressed: () => notifier.toggleReplies(item),
                        ),
                      const Spacer(),
                      if (canCommentReply && !isReply)
                        CalmIconButton(
                          icon: Icons.reply_rounded,
                          size: m.isMobile ? 36 : 26,
                          iconSize: m.isMobile ? 20 : 14,
                          tooltip: t.comments.postReply,
                          onPressed: posting
                              ? null
                              : () => _postReply(notifier, item),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        if (!isReply && isExpanded) ...[
          const SizedBox(height: 6),
          if (loadingReplies)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 6, horizontal: 4),
              child: CalmLoading(size: 16),
            ),
          for (var i = 0; i < replies.length; i++)
            KeyedSubtree(
              key: ValueKey(
                'reply_${item.id}_${replies[i].id}_${i}_${replies[i].avatarUrl}_${replies[i].avatarPath}',
              ),
              child: _buildCommentCell(
                replies[i],
                notifier: notifier,
                canCommentReply: canCommentReply,
                posting: posting,
                isReply: true,
                keySeed: '$keySeed-$i',
              ),
            ),
          if (replies.isEmpty && !loadingReplies)
            Padding(
              padding: const EdgeInsets.only(left: 34, top: 4),
              child: Text(
                t.comments.noReplies,
                style: TextStyle(fontSize: m.caption, color: c.text3),
              ),
            ),
          if (!hasReachedMaxReplies && !loadingReplies)
            Padding(
              padding: const EdgeInsets.only(left: 30, top: 2),
              child: Align(
                alignment: Alignment.centerLeft,
                child: CalmButton(
                  label: t.comments.loadMoreReplies,
                  variant: CalmButtonVariant.ghost,
                  size: CalmButtonSize.xs,
                  onPressed: () => notifier.loadMoreReplies(item),
                ),
              ),
            ),
        ],
      ],
    );

    if (isReply) {
      return Padding(
        padding: const EdgeInsets.only(left: 30, bottom: 6),
        child: Container(
          padding: const EdgeInsets.fromLTRB(10, 8, 10, 6),
          decoration: BoxDecoration(
            color: c.bg,
            borderRadius: BorderRadius.circular(14),
          ),
          child: body,
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: CalmCard(
        padding: const EdgeInsets.fromLTRB(12, 11, 12, 8),
        child: body,
      ),
    );
  }

  Widget _buildAvatar(CommentItem item, {bool isReply = false}) {
    final size = isReply ? 26.0 : 36.0;
    final fallback = CalmAvatar(
      text: item.authorName.let(convertChineseForDisplay),
      size: size,
    );
    if (item.avatarUrl.trim().isEmpty && item.avatarPath.trim().isEmpty) {
      return fallback;
    }
    final pictureInfo = PictureInfo(
      from: widget.from,
      url: item.avatarUrl,
      path: item.avatarPath,
      cartoonId: item.id,
      pictureType: PictureType.user,
    );
    return SizedBox(
      width: size,
      height: size,
      child: Consumer(
        builder: (context, ref, _) {
          final imageState = ref.watch(
            cachedPictureProvider(pictureInfo: pictureInfo),
          );
          return imageState.when(
            loading: () => CalmAvatar(icon: Icons.person_rounded, size: size),
            data: (imagePath) {
              if (pictureInfo.url.contains('nopic-Male.gif')) {
                return ClipOval(
                  child: Image.asset(
                    'asset/image/assets/default_cover.png',
                    width: size,
                    height: size,
                    fit: BoxFit.cover,
                  ),
                );
              }
              return GestureDetector(
                onTap: () => context.pushRoute(
                  FullRouteImageRoute(imagePath: imagePath),
                ),
                child: ClipOval(
                  child: SizedBox(
                    width: size,
                    height: size,
                    child: localImage(imagePath, fit: BoxFit.cover),
                  ),
                ),
              );
            },
            error: (error, _) {
              if (isPictureNotFoundError(error)) {
                return ClipOval(
                  child: Image.asset(
                    'asset/image/assets/default_cover.png',
                    width: size,
                    height: size,
                    fit: BoxFit.cover,
                  ),
                );
              }
              return Tooltip(
                message: t.common.reload,
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    onTap: () => ref.invalidate(
                      cachedPictureProvider(pictureInfo: pictureInfo),
                    ),
                    child: CalmAvatar(icon: Icons.refresh_rounded, size: size),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  /// 底部常驻评论输入条：轻盈 surface 底 + 胶囊输入框 + 主按钮发送。
  Widget _buildComposer({
    required bool posting,
    required Comments notifier,
    required bool isLeftHand,
  }) {
    final c = context.calm;
    final field = Expanded(
      child: CalmTextField(
        controller: _composeController,
        hintText: t.comments.postCommentHint,
        prefixIcon: Icons.chat_bubble_outline_rounded,
        clearable: true,
        onSubmitted: (_) =>
            _submitComposer(posting: posting, notifier: notifier),
      ),
    );
    final send = CalmButton(
      label: t.comments.confirm,
      icon: Icons.send_rounded,
      variant: CalmButtonVariant.primary,
      size: CalmButtonSize.sm,
      loading: posting,
      onPressed: posting
          ? null
          : () => _submitComposer(posting: posting, notifier: notifier),
    );

    return Container(
      decoration: BoxDecoration(
        color: c.surface,
        border: Border(top: BorderSide(color: c.border)),
      ),
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
      child: SafeArea(
        top: false,
        left: false,
        right: false,
        child: Row(
          children: isLeftHand
              ? [send, const SizedBox(width: 8), field]
              : [field, const SizedBox(width: 8), send],
        ),
      ),
    );
  }

  Future<void> _submitComposer({
    required bool posting,
    required Comments notifier,
  }) async {
    if (posting) {
      return;
    }
    final content = _composeController.text.trim();
    if (content.isEmpty) {
      return;
    }
    await notifier.postComicComment(content);
    if (!mounted) {
      return;
    }
    if (ref.read(_commentsProvider).noticeMessage == t.comments.postSuccess) {
      _composeController.clear();
    }
  }

  Future<void> _postReply(Comments notifier, CommentItem item) async {
    final content = await _openInputDialog(
      title: t.comments.postReply,
      hint: t.comments.postReplyHint,
    );
    if (content.isEmpty || !mounted) {
      return;
    }
    await notifier.postReply(item, content);
  }

  Future<String> _openInputDialog({
    required String title,
    required String hint,
  }) async {
    final controller = TextEditingController();
    final result = await showCalmDialog<String>(
      context,
      title: title,
      icon: Icons.chat_bubble_outline_rounded,
      maxWidth: 440,
      bodyBuilder: (ctx) => CalmTextArea(
        controller: controller,
        hintText: hint,
        minLines: 3,
        maxLines: 6,
      ),
      actionsBuilder: (ctx) => [
        CalmButton(
          label: t.comments.cancel,
          variant: CalmButtonVariant.ghost,
          onPressed: () => Navigator.of(ctx).pop(''),
        ),
        CalmButton(
          label: t.comments.confirm,
          variant: CalmButtonVariant.primary,
          onPressed: () => Navigator.of(ctx).pop(controller.text.trim()),
        ),
      ],
    );
    controller.dispose();
    return (result ?? '').trim();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) {
      return;
    }
    final max = _scrollController.position.maxScrollExtent;
    final current = _scrollController.offset;
    if (current >= max * 0.9) {
      ref.read(_commentsProvider.notifier).loadMore();
    }
  }
}
