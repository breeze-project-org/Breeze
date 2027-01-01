// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plugin_paged_comic_list_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(pluginPagedComicListConfig)
final pluginPagedComicListConfigProvider =
    PluginPagedComicListConfigProvider._();

final class PluginPagedComicListConfigProvider
    extends
        $FunctionalProvider<
          PluginPagedComicListConfig?,
          PluginPagedComicListConfig?,
          PluginPagedComicListConfig?
        >
    with $Provider<PluginPagedComicListConfig?> {
  PluginPagedComicListConfigProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pluginPagedComicListConfigProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pluginPagedComicListConfigHash();

  @$internal
  @override
  $ProviderElement<PluginPagedComicListConfig?> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PluginPagedComicListConfig? create(Ref ref) {
    return pluginPagedComicListConfig(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PluginPagedComicListConfig? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PluginPagedComicListConfig?>(value),
    );
  }
}

String _$pluginPagedComicListConfigHash() =>
    r'c12d4a21f435626a762fc9e77bbacaae2e048eca';

/// 分页漫画列表 Notifier（由 `PluginPagedComicListView` 局部 `ProviderScope` 隔离）。

@ProviderFor(PluginPagedComicList)
final pluginPagedComicListProvider = PluginPagedComicListProvider._();

/// 分页漫画列表 Notifier（由 `PluginPagedComicListView` 局部 `ProviderScope` 隔离）。
final class PluginPagedComicListProvider
    extends $NotifierProvider<PluginPagedComicList, PluginPagedComicListState> {
  /// 分页漫画列表 Notifier（由 `PluginPagedComicListView` 局部 `ProviderScope` 隔离）。
  PluginPagedComicListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pluginPagedComicListProvider',
        isAutoDispose: false,
        dependencies: <ProviderOrFamily>[pluginPagedComicListConfigProvider],
        $allTransitiveDependencies: <ProviderOrFamily>[
          PluginPagedComicListProvider.$allTransitiveDependencies0,
        ],
      );

  static final $allTransitiveDependencies0 = pluginPagedComicListConfigProvider;

  @override
  String debugGetCreateSourceHash() => _$pluginPagedComicListHash();

  @$internal
  @override
  PluginPagedComicList create() => PluginPagedComicList();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PluginPagedComicListState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PluginPagedComicListState>(value),
    );
  }
}

String _$pluginPagedComicListHash() =>
    r'ab6f7f64cf9339192c6eca1fa313fc751c32eed7';

/// 分页漫画列表 Notifier（由 `PluginPagedComicListView` 局部 `ProviderScope` 隔离）。

abstract class _$PluginPagedComicList
    extends $Notifier<PluginPagedComicListState> {
  PluginPagedComicListState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<PluginPagedComicListState, PluginPagedComicListState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PluginPagedComicListState, PluginPagedComicListState>,
              PluginPagedComicListState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
