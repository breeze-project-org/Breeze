import 'dart:async';
import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:zephyr/i18n/strings.g.dart';
import 'package:zephyr/main.dart';
import 'package:zephyr/page/plugin_store/models/cloud_plugin_item.dart';
import 'package:zephyr/plugin/plugin_install_service.dart';
import 'package:zephyr/plugin/plugin_registry_service.dart';
import 'package:zephyr/plugin/utils/plugin_cloud_download_utils.dart';
import 'package:zephyr/plugin/utils/plugin_version_utils.dart';
import 'package:zephyr/util/json/json_value.dart';
import 'package:zephyr/widgets/toast.dart';

part 'plugin_store_provider.freezed.dart';
part 'plugin_store_provider.g.dart';

@freezed
abstract class PluginStoreState with _$PluginStoreState {
  const factory PluginStoreState({
    @Default(false) bool installing,
    @Default('') String installMessage,
    @Default(false) bool cloudLoading,
    @Default('') String cloudError,
    @Default(<CloudPluginItem>[]) List<CloudPluginItem> cloudPlugins,
  }) = _PluginStoreState;
}

/// 插件商店 Notifier：管理云端插件列表与安装进度。
@riverpod
class PluginStore extends _$PluginStore {
  @override
  PluginStoreState build() {
    unawaited(Future.microtask(loadCloudPlugins));
    return const PluginStoreState();
  }

  Future<void> loadCloudPlugins() async {
    if (!ref.mounted) return;
    state = state.copyWith(cloudLoading: true);
    try {
      final payload = await fetchCloudPluginListWithCdnFallback();
      final decoded = jsonDecode(payload);
      final entries = asJsonList(decoded)
          .map((item) => CloudPluginItem.fromJson(asJsonMap(item)))
          .where((item) => item.manifest.uuid.trim().isNotEmpty)
          .toList();
      if (!ref.mounted) return;
      state = state.copyWith(
        cloudPlugins: entries,
        cloudLoading: false,
        cloudError: '',
      );
    } catch (e, stackTrace) {
      logger.w('拉取云端插件列表失败', error: e, stackTrace: stackTrace);
      if (!ref.mounted) return;
      state = state.copyWith(
        cloudLoading: false,
        cloudError: t.plugin.cloudPluginsLoadFailed(error: e),
      );
    }
  }

  Future<void> installFromCloud(CloudPluginItem item) async {
    if (!ref.mounted || state.installing) return;
    final name = item.manifest.name.trim().isEmpty
        ? item.repo
        : item.manifest.name.trim();
    final uuid = item.manifest.uuid.trim();
    final localState = uuid.isNotEmpty
        ? PluginRegistryService.I.getByUuid(uuid)
        : null;
    final isInstalled = localState != null && !localState.isDeleted;
    final cloudVersion = item.manifest.version.trim();
    final hasUpdate =
        isInstalled &&
        cloudVersion.isNotEmpty &&
        compareVersion(cloudVersion, localState.version.trim()) > 0;
    final installMessage = !isInstalled
        ? t.plugin.installingFromCloud(name: name)
        : hasUpdate
        ? t.plugin.updatingFromCloud(name: name)
        : t.plugin.overwritingFromCloud(name: name);
    state = state.copyWith(installing: true, installMessage: installMessage);
    try {
      final message = await PluginInstallService.I.installFromCloud(item);
      _reportInstallSuccess(message);
    } catch (e) {
      logger.e(e);
      _reportInstallFailure(
        t.plugin.cloudDownloadFailed(
          error: normalizePluginInstallErrorMessage(e),
        ),
      );
    }
  }

  Future<void> installFromLocalBytes(
    List<int> bytes, {
    required String fileName,
  }) async {
    if (!ref.mounted || state.installing) return;
    state = state.copyWith(
      installing: true,
      installMessage: t.plugin.installingFromLocal,
    );
    try {
      final message = await PluginInstallService.I.installFromLocalBytes(
        bytes,
        fileName: fileName,
      );
      _reportInstallSuccess(message);
    } catch (e) {
      logger.e(e);
      _reportInstallFailure(
        t.plugin.readLocalPluginFailed(
          error: normalizePluginInstallErrorMessage(e),
        ),
      );
    }
  }

  Future<void> installFromNetworkUrl(String rawUrl) async {
    if (!ref.mounted || state.installing) return;
    state = state.copyWith(
      installing: true,
      installMessage: t.plugin.installingFromNetwork,
    );
    try {
      final message = await PluginInstallService.I.installFromNetworkUrl(
        rawUrl,
      );
      _reportInstallSuccess(message);
    } catch (e) {
      logger.e(e);
      _reportInstallFailure(
        t.plugin.networkDownloadFailed(
          error: normalizePluginInstallErrorMessage(e),
        ),
      );
    }
  }

  void _reportInstallFailure(String message) {
    if (ref.mounted) {
      state = state.copyWith(installing: false, installMessage: '');
    }
    showErrorToast(message);
  }

  void _reportInstallSuccess(String message) {
    if (ref.mounted) {
      state = state.copyWith(installing: false, installMessage: '');
    }
    showSuccessToast(message);
  }
}
