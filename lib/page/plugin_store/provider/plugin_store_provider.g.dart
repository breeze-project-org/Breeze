// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plugin_store_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 插件商店 Notifier：管理云端插件列表与安装进度。

@ProviderFor(PluginStore)
final pluginStoreProvider = PluginStoreProvider._();

/// 插件商店 Notifier：管理云端插件列表与安装进度。
final class PluginStoreProvider
    extends $NotifierProvider<PluginStore, PluginStoreState> {
  /// 插件商店 Notifier：管理云端插件列表与安装进度。
  PluginStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pluginStoreProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pluginStoreHash();

  @$internal
  @override
  PluginStore create() => PluginStore();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PluginStoreState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PluginStoreState>(value),
    );
  }
}

String _$pluginStoreHash() => r'38f16b4e076d7426bf33b645e3f9ebd63a617622';

/// 插件商店 Notifier：管理云端插件列表与安装进度。

abstract class _$PluginStore extends $Notifier<PluginStoreState> {
  PluginStoreState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PluginStoreState, PluginStoreState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PluginStoreState, PluginStoreState>,
              PluginStoreState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
