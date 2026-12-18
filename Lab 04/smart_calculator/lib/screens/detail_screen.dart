import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/calculation.dart';
import '../state/calculator_state.dart';
import '../widgets/big_sur_style.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.id, required this.state});

  final String id;
  final CalculatorState state;

  Future<void> _shareResult(
    BuildContext context,
    Calculation calculation,
  ) async {
    final text = '${calculation.expression} = ${calculation.formattedResult}';
    try {
      await SharePlus.instance.share(
        ShareParams(text: text, subject: 'Smart Calculator Result'),
      );
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No app available to share result.')),
        );
      }
    }
  }

  Future<void> _openReference(BuildContext context) async {
    final uri = Uri.parse('https://docs.flutter.dev');
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open reference URL.')),
        );
      }
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No browser available to open link.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final isDark = state.isDarkMode;
        final calculation = state.getById(id);
        final glassBtnBg = isDark
            ? const Color(0xFF232730).withValues(alpha: 0.78)
            : Colors.white.withValues(alpha: 0.72);
        final glassBorder = isDark
            ? Colors.white.withValues(alpha: 0.12)
            : Colors.white.withValues(alpha: 0.90);

        return BigSurBackground(
          isDark: isDark,
          child: Scaffold(
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              scrolledUnderElevation: 0,
              title: const Text(
                'Calculation Details',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              actions: [
                IconButton(
                  tooltip: 'Toggle theme',
                  onPressed: state.toggleDarkMode,
                  icon: Icon(
                    isDark ? Icons.light_mode : Icons.dark_mode,
                    color: BigSurColors.accentBlue,
                  ),
                ),
              ],
            ),
            body: SafeArea(
              top: false,
              child: calculation == null
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text('Calculation not found.'),
                          const SizedBox(height: 12),
                          ElevatedButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Go Back'),
                          ),
                        ],
                      ),
                    )
                  : SingleChildScrollView(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          GlassCard(
                            isDark: isDark,
                            borderRadius: 22,
                            padding: const EdgeInsets.all(22),
                            child: Column(
                              children: [
                                Text(
                                  calculation.expression,
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.onSurfaceVariant,
                                      ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  '= ${calculation.formattedResult}',
                                  style: const TextStyle(
                                    fontSize: 40,
                                    fontWeight: FontWeight.bold,
                                    color: BigSurColors.accentBlue,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'Calculation result',
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelMedium
                                      ?.copyWith(
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.onSurfaceVariant,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 14),
                          GlassCard(
                            isDark: isDark,
                            borderRadius: 20,
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              children: [
                                _InfoRow(
                                  label: 'First number',
                                  value: Calculation.formatNumber(
                                    calculation.numberA,
                                  ),
                                ),
                                const Divider(height: 22),
                                _InfoRow(
                                  label: 'Second number',
                                  value: Calculation.formatNumber(
                                    calculation.numberB,
                                  ),
                                ),
                                const Divider(height: 22),
                                _InfoRow(
                                  label: 'Operation',
                                  value:
                                      '${calculation.operation.label} (${calculation.operation.symbol})',
                                ),
                                const Divider(height: 22),
                                _InfoRow(
                                  label: 'Time',
                                  value: calculation.formattedTime,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                          ElevatedButton.icon(
                            onPressed: () =>
                                Navigator.pop(context, calculation),
                            icon: const Icon(Icons.refresh),
                            label: const Text(
                              'Reuse Calculation',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            style: ElevatedButton.styleFrom(
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              backgroundColor: BigSurColors.accentBlue,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          ElevatedButton.icon(
                            onPressed: () => _shareResult(context, calculation),
                            icon: const Icon(Icons.share),
                            label: const Text('Share Result'),
                            style: ElevatedButton.styleFrom(
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              backgroundColor: glassBtnBg,
                              foregroundColor: BigSurColors.accentBlue,
                              side: BorderSide(color: glassBorder),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          ElevatedButton.icon(
                            onPressed: () => _openReference(context),
                            icon: const Icon(Icons.open_in_browser),
                            label: const Text('Open Flutter Reference'),
                            style: ElevatedButton.styleFrom(
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              backgroundColor: glassBtnBg,
                              foregroundColor: Theme.of(
                                context,
                              ).colorScheme.onSurface,
                              side: BorderSide(color: glassBorder),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          ElevatedButton.icon(
                            onPressed: () {
                              state.deleteCalculation(calculation.id);
                              Navigator.pop(context);
                            },
                            icon: const Icon(Icons.delete_outline),
                            label: const Text('Delete Calculation'),
                            style: ElevatedButton.styleFrom(
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              backgroundColor: glassBtnBg,
                              foregroundColor: Theme.of(
                                context,
                              ).colorScheme.error,
                              side: BorderSide(color: glassBorder),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
          ),
        );
      },
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        Text(
          value,
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
