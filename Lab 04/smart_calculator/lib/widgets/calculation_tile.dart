import 'package:material_ui/material_ui.dart';

import '../models/calculation.dart';
import 'big_sur_style.dart';

class CalculationTile extends StatelessWidget {
  const CalculationTile({
    super.key,
    required this.item,
    required this.isDark,
    required this.onTap,
    required this.onLongPress,
  });

  final Calculation item;
  final bool isDark;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  @override
  Widget build(BuildContext context) {
    final (badgeBg, badgeFg) = operationColors(item.operation, isDark);

    return GlassCard(
      isDark: isDark,
      borderRadius: 16,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          onLongPress: onLongPress,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: badgeBg,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    item.operation.symbol,
                    style: TextStyle(
                      color: badgeFg,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.expression,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item.formattedTime,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  item.formattedResult,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: badgeFg,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

(Color, Color) operationColors(Operation operation, bool isDark) {
  if (isDark) {
    return switch (operation) {
      Operation.add => (
        const Color(0xFF1991FF).withValues(alpha: 0.22),
        const Color(0xFF60B6FF),
      ),
      Operation.subtract => (
        const Color(0xFF38BDF8).withValues(alpha: 0.20),
        const Color(0xFF7DD3FC),
      ),
      Operation.multiply => (
        const Color(0xFFA855F7).withValues(alpha: 0.22),
        const Color(0xFFD8B4FE),
      ),
      Operation.divide => (
        const Color(0xFFF97316).withValues(alpha: 0.22),
        const Color(0xFFFDBA74),
      ),
      Operation.modulo => (
        const Color(0xFF14B8A6).withValues(alpha: 0.22),
        const Color(0xFF5EEAD4),
      ),
      Operation.power => (
        const Color(0xFFEC4899).withValues(alpha: 0.22),
        const Color(0xFFF9A8D4),
      ),
    };
  }

  return switch (operation) {
    Operation.add => (const Color(0xFFDBEAFE), const Color(0xFF005DB2)),
    Operation.subtract => (const Color(0xFFE0F2FE), const Color(0xFF0369A1)),
    Operation.multiply => (const Color(0xFFF3E8FF), const Color(0xFF7E22CE)),
    Operation.divide => (const Color(0xFFFFEDD5), const Color(0xFFC2410C)),
    Operation.modulo => (const Color(0xFFCCFBF1), const Color(0xFF0F766E)),
    Operation.power => (const Color(0xFFFCE7F3), const Color(0xFFBE185D)),
  };
}
