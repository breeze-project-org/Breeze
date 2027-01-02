import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zephyr/i18n/strings.g.dart';
import 'package:zephyr/main.dart';
import 'package:zephyr/page/plugin_store/provider/plugin_store_provider.dart';
import 'package:zephyr/page/plugin_store/widgets/cloud_plugin_card.dart';
import 'package:zephyr/page/plugin_store/widgets/plugin_store_status_banner.dart';
import 'package:zephyr/plugin/utils/plugin_local_file_picker.dart';
import 'package:zephyr/provider/plugin_registry_provider.dart';
import 'package:zephyr/ui/ui.dart';
import 'package:zephyr/util/system/external_link.dart';
import 'package:zephyr/widgets/toast.dart';

@RoutePage()
class PluginStorePage extends StatelessWidget {
  const PluginStorePage({super.key});

  @override
  Widget build(BuildContext context) => const PluginStorePageContent();
}

class PluginStorePageContent extends ConsumerStatefulWidget {
  const PluginStorePageContent({super.key});

  @override
  ConsumerState<PluginStorePageContent> createState() =>
      _PluginStorePageContentState();
}

class _PluginStorePageContentState
    extends ConsumerState<PluginStorePageContent> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    setState(() {});
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cloudLoading = ref.watch(
      pluginStoreProvider.select((s) => s.cloudLoading),
    );
    return CalmPageScaffold(
      title: t.plugin.store,
      maxContentWidth: 840,
      bottomSafeArea: false,
      actions: [
        CalmIconButton(
          icon: Icons.refresh_rounded,
          tooltip: t.common.refresh,
          onPressed: cloudLoading
              ? null
              : () => unawaited(
                  ref.read(pluginStoreProvider.notifier).loadCloudPlugins(),
                ),
        ),
      ],
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          16,
          12,
          16,
          32 + MediaQuery.paddingOf(context).bottom,
        ),
        children: [
          CalmTextField(
            controller: _searchController,
            prefixIcon: Icons.search_rounded,
            hintText: t.plugin.searchHint,
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 12),
          Consumer(
            builder: (context, installRef, _) {
              final installing = installRef.watch(
                pluginStoreProvider.select((s) => s.installing),
              );
              return _buildInstallButtons(installing);
            },
          ),
          const SizedBox(height: 18),
          _buildCloudPluginsSection(),
        ],
      ).withWindowsWheel(),
    );
  }

  Widget _buildInstallButtons(bool installing) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        CalmButton(
          label: t.plugin.localInstall,
          icon: Icons.folder_open_outlined,
          variant: CalmButtonVariant.tonal,
          size: CalmButtonSize.sm,
          onPressed: installing ? null : _installFromLocal,
        ),
        CalmButton(
          label: t.plugin.networkInstall,
          icon: Icons.language_rounded,
          variant: CalmButtonVariant.secondary,
          size: CalmButtonSize.sm,
          onPressed: installing ? null : _installFromNetwork,
        ),
      ],
    );
  }

  Widget _buildCloudPluginsSection() {
    final notifier = ref.read(pluginStoreProvider.notifier);
    final installedPlugins = ref.watch(
      pluginRegistryProvider.select((s) => s.plugins),
    );
    final (installing: installing, installMessage: installMessage) = ref.watch(
      pluginStoreProvider.select(
        (s) => (installing: s.installing, installMessage: s.installMessage),
      ),
    );
    final (
      cloudLoading: cloudLoading,
      cloudError: cloudError,
      cloudPlugins: cloudPlugins,
    ) = ref.watch(
      pluginStoreProvider.select(
        (s) => (
          cloudLoading: s.cloudLoading,
          cloudError: s.cloudError,
          cloudPlugins: s.cloudPlugins,
        ),
      ),
    );
    final m = context.calmMetrics;
    final query = _searchController.text.trim().toLowerCase();
    final displayPlugins = cloudPlugins.where((item) {
      if (query.isEmpty) return true;
      final name = item.manifest.name.toLowerCase();
      final creator = item.manifest.authorOf(item.repo).toLowerCase();
      final repo = item.repo.toLowerCase();
      return name.contains(query) ||
          creator.contains(query) ||
          repo.contains(query);
    }).toList();

    final hasData = cloudPlugins.isNotEmpty;
    final hasError = cloudError.trim().isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (installing) ...[
          PluginStoreStatusBanner(message: installMessage),
          const SizedBox(height: 12),
        ],
        CalmSectionHeader(
          title: t.plugin.cloudPlugins,
          countText: hasData ? '${displayPlugins.length}' : null,
          trailing: CalmIconButton(
            icon: Icons.refresh_rounded,
            size: m.isMobile ? 32 : 26,
            iconSize: m.isMobile ? 18 : 14,
            tooltip: cloudLoading ? t.common.loading : t.common.refresh,
            loading: cloudLoading,
            onPressed: notifier.loadCloudPlugins,
          ),
        ),
        const SizedBox(height: 10),
        if (cloudLoading && !hasData && !hasError)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 28),
            child: Center(child: CalmLoading(label: t.common.loading)),
          )
        else if (hasError && !hasData)
          CalmErrorState(
            title: t.plugin.cloudPlugins,
            errorDetail: cloudError,
            retryLabel: t.common.retry,
            retrying: cloudLoading,
            onRetry: notifier.loadCloudPlugins,
          )
        else if (!hasData)
          CalmEmptyState(
            icon: Icons.cloud_off_rounded,
            title: t.plugin.noCloudPlugins,
          )
        else if (displayPlugins.isEmpty)
          CalmEmptyState(
            icon: Icons.search_off_rounded,
            title: t.plugin.noMatchingPlugins,
          )
        else
          Column(
            children: displayPlugins
                .map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: CloudPluginCard(
                      item: item,
                      localState: item.manifest.uuid.trim().isNotEmpty
                          ? installedPlugins[item.manifest.uuid.trim()]
                          : null,
                      installing: installing,
                      onOpenHome: _openExternalUrl,
                      onInstall: () =>
                          unawaited(notifier.installFromCloud(item)),
                    ),
                  ),
                )
                .toList(),
          ),
        if (hasError && hasData) ...[
          const SizedBox(height: 10),
          CalmStatusBanner(title: cloudError, tone: CalmTone.danger),
        ],
      ],
    );
  }

  Future<void> _openExternalUrl(String rawUrl) async {
    final resolved = rawUrl.trim();
    if (resolved.isEmpty) {
      return;
    }
    final uri = Uri.tryParse(resolved);
    if (uri == null) {
      showErrorToast(t.plugin.invalidLink(url: resolved));
      return;
    }
    final opened = await openExternalUrl(uri);
    if (!opened) {
      showErrorToast(t.plugin.cannotOpenLink(url: resolved));
    }
  }

  Future<void> _installFromLocal() async {
    try {
      final file = await pickPluginScriptFile();
      if (file == null) {
        return;
      }
      final bytes = await file.readAsBytes();
      if (!mounted) {
        return;
      }
      await ref
          .read(pluginStoreProvider.notifier)
          .installFromLocalBytes(bytes, fileName: file.name);
    } catch (e) {
      logger.e(e);
      showErrorToast(t.plugin.readLocalPluginFailed(error: e.toString()));
    }
  }

  Future<void> _installFromNetwork() async {
    final url = await _showInputDialog(
      context,
      title: t.plugin.addFromNetwork,
      hintText: t.plugin.networkInstallHint,
    );
    if (url == null) {
      return;
    }

    final resolvedUrl = url.trim();
    if (resolvedUrl.isEmpty) {
      showErrorToast(t.plugin.urlCannotBeEmpty);
      return;
    }

    if (!mounted) {
      return;
    }
    await ref
        .read(pluginStoreProvider.notifier)
        .installFromNetworkUrl(resolvedUrl);
  }

  Future<String?> _showInputDialog(
    BuildContext context, {
    required String title,
    required String hintText,
  }) {
    final controller = TextEditingController();
    return showCalmDialog<String>(
      context,
      title: title,
      icon: Icons.link_rounded,
      bodyBuilder: (dialogContext) => CalmTextField(
        controller: controller,
        prefixIcon: Icons.link_rounded,
        hintText: hintText,
        onSubmitted: (value) => Navigator.of(dialogContext).pop(value),
      ),
      actionsBuilder: (dialogContext) => [
        CalmButton(
          label: t.common.cancel,
          variant: CalmButtonVariant.ghost,
          size: CalmButtonSize.xs,
          onPressed: () => Navigator.of(dialogContext).pop(),
        ),
        CalmButton(
          label: t.plugin.startInstall,
          variant: CalmButtonVariant.primary,
          size: CalmButtonSize.xs,
          onPressed: () => Navigator.of(dialogContext).pop(controller.text),
        ),
      ],
    );
  }
}
