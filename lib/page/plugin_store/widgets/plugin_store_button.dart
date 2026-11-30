import 'package:material_ui/material_ui.dart';
import 'package:zephyr/ui/ui.dart';

class PluginStoreButton extends StatelessWidget {
  const PluginStoreButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
    required this.variant,
    required this.size,
    this.loading = false,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onPressed;
  final CalmButtonVariant variant;
  final CalmButtonSize size;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    if (!context.calm.isClassic) {
      return CalmButton(
        label: label,
        icon: icon,
        onPressed: onPressed,
        variant: variant,
        size: size,
        loading: loading,
      );
    }
    return OutlinedButton(
      onPressed: loading ? null : onPressed,
      style: OutlinedButton.styleFrom(
        visualDensity: VisualDensity.compact,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        minimumSize: const Size(0, 36),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (size != CalmButtonSize.xs) ...[
            Icon(icon, size: 16),
            const SizedBox(width: 6),
          ],
          Flexible(child: Text(label)),
        ],
      ),
    );
  }
}
