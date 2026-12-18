import 'package:material_ui/material_ui.dart';

import '../models/calculation.dart';
import '../state/calculator_state.dart';
import '../widgets/big_sur_style.dart';
import '../widgets/calculation_tile.dart';
import 'detail_screen.dart';
import 'history_screen.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key, required this.state});

  final CalculatorState state;

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final TextEditingController _controllerA = TextEditingController();
  final TextEditingController _controllerB = TextEditingController();

  Operation _selectedOp = Operation.add;
  String _resultText = '--';
  String? _errorMessage;

  @override
  void dispose() {
    _controllerA.dispose();
    _controllerB.dispose();
    super.dispose();
  }

  void _onCalculate() {
    final outcome = widget.state.evaluate(
      rawA: _controllerA.text,
      rawB: _controllerB.text,
      operation: _selectedOp,
    );
    setState(() {
      if (outcome.error != null) {
        _errorMessage = outcome.error;
      } else {
        _errorMessage = null;
        _resultText = outcome.record!.formattedResult;
      }
    });
  }

  void _onReset() {
    _controllerA.clear();
    _controllerB.clear();
    setState(() {
      _selectedOp = Operation.add;
      _resultText = '--';
      _errorMessage = null;
    });
  }

  void _applyReuse(Calculation item) {
    _controllerA.text = Calculation.formatNumber(item.numberA);
    _controllerB.text = Calculation.formatNumber(item.numberB);
    setState(() {
      _selectedOp = item.operation;
      _resultText = '--';
      _errorMessage = null;
    });
  }

  Future<void> _openDetail(String id) async {
    final reuseTarget = await Navigator.push<Calculation>(
      context,
      MaterialPageRoute(
        builder: (_) => DetailScreen(id: id, state: widget.state),
      ),
    );
    if (reuseTarget != null && mounted) {
      _applyReuse(reuseTarget);
    }
  }

  Future<void> _openHistory() async {
    final reuseTarget = await Navigator.push<Calculation>(
      context,
      MaterialPageRoute(
        builder: (_) => HistoryScreen(state: widget.state),
      ),
    );
    if (reuseTarget != null && mounted) {
      _applyReuse(reuseTarget);
    }
  }

  Future<void> _confirmDelete(Calculation item) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Calculation'),
        content: Text(
          'Remove "${item.expression} = ${item.formattedResult}" from history?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              'Delete',
              style: TextStyle(color: Theme.of(ctx).colorScheme.error),
            ),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      widget.state.deleteCalculation(item.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.state,
      builder: (context, _) {
        final isDark = widget.state.isDarkMode;
        final history = widget.state.history;
        final recent = history.take(5).toList();
        final glassFieldBg = isDark
            ? const Color(0xFF2B303A).withValues(alpha: 0.85)
            : Colors.white.withValues(alpha: 0.72);
        final glassBorder = isDark
            ? Colors.white.withValues(alpha: 0.12)
            : Colors.white.withValues(alpha: 0.92);

        return BigSurBackground(
          isDark: isDark,
          child: Scaffold(
            backgroundColor: Colors.transparent,
            resizeToAvoidBottomInset: false,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              scrolledUnderElevation: 0,
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Smart Calculator',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Đàm Huỳnh Hoài Nam - 24090022',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              actions: [
                IconButton(
                  onPressed: widget.state.toggleDarkMode,
                  tooltip: 'Toggle theme',
                  icon: Icon(
                    isDark ? Icons.light_mode : Icons.dark_mode,
                    color: BigSurColors.accentBlue,
                  ),
                ),
              ],
            ),
            body: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    GlassCard(
                      isDark: isDark,
                      borderRadius: 22,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 14,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text.rich(
                            TextSpan(
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onSurfaceVariant,
                                  ),
                              children: [
                                TextSpan(
                                  text: _controllerA.text.trim().isEmpty
                                      ? '0'
                                      : _controllerA.text.trim(),
                                ),
                                TextSpan(
                                  text: ' ${_selectedOp.symbol} ',
                                  style: const TextStyle(
                                    color: BigSurColors.accentBlue,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                TextSpan(
                                  text: _controllerB.text.trim().isEmpty
                                      ? '0'
                                      : _controllerB.text.trim(),
                                ),
                              ],
                            ),
                            textAlign: TextAlign.end,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '= $_resultText',
                            textAlign: TextAlign.end,
                            style: const TextStyle(
                              fontSize: 34,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: _NumberField(
                            controller: _controllerA,
                            label: 'First number',
                            fillColor: glassFieldBg,
                            borderColor: glassBorder,
                            onChanged: (_) => setState(() {
                              _errorMessage = null;
                            }),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _NumberField(
                            controller: _controllerB,
                            label: 'Second number',
                            fillColor: glassFieldBg,
                            borderColor: glassBorder,
                            onChanged: (_) => setState(() {
                              _errorMessage = null;
                            }),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: Operation.values.map((op) {
                        final isSelected = _selectedOp == op;
                        return Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 3),
                            child: ElevatedButton(
                              onPressed: () => setState(() {
                                _selectedOp = op;
                                _errorMessage = null;
                              }),
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12,
                                ),
                                elevation: 0,
                                backgroundColor: isSelected
                                    ? BigSurColors.accentBlue
                                    : glassFieldBg,
                                foregroundColor: isSelected
                                    ? Colors.white
                                    : BigSurColors.accentBlue,
                                side: isSelected
                                    ? BorderSide.none
                                    : BorderSide(color: glassBorder),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              child: Text(
                                op.symbol,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        onPressed: _onCalculate,
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          backgroundColor: BigSurColors.accentBlue,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text(
                          '=  Calculate',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    if (_errorMessage != null) ...[
                      const SizedBox(height: 6),
                      Text(
                        _errorMessage!,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                    const SizedBox(height: 10),
                    Text(
                      'Supported operations',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    GlassCard(
                      isDark: isDark,
                      borderRadius: 16,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      child: SizedBox(
                        height: 74,
                        child: ListView(
                          children: Operation.values
                              .map(
                                (op) => Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 2,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        '${op.symbol}  ${op.label}',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(
                                              fontWeight: FontWeight.w600,
                                              color: BigSurColors.accentBlue,
                                            ),
                                      ),
                                      Text(
                                        op.description,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(
                                              color: Theme.of(
                                                context,
                                              ).colorScheme.onSurfaceVariant,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Recent calculations',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Expanded(
                      child: recent.isEmpty
                          ? Align(
                              alignment: Alignment.topCenter,
                              child: GlassCard(
                                isDark: isDark,
                                borderRadius: 14,
                                padding: const EdgeInsets.all(14),
                                child: SizedBox(
                                  width: double.infinity,
                                  child: Text(
                                    'No calculations yet. Tap Calculate to add one.',
                                    style: Theme.of(context).textTheme.bodySmall
                                        ?.copyWith(
                                          color: Theme.of(
                                            context,
                                          ).colorScheme.onSurfaceVariant,
                                        ),
                                  ),
                                ),
                              ),
                            )
                          : ListView.separated(
                              itemCount: recent.length,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(height: 8),
                              itemBuilder: (context, index) {
                                final item = recent[index];
                                return CalculationTile(
                                  item: item,
                                  isDark: isDark,
                                  onTap: () => _openDetail(item.id),
                                  onLongPress: () => _confirmDelete(item),
                                );
                              },
                            ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: _onReset,
                            style: ElevatedButton.styleFrom(
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              backgroundColor: glassFieldBg,
                              foregroundColor: BigSurColors.accentBlue,
                              side: BorderSide(color: glassBorder),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            child: const Text('AC  Reset'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: _openHistory,
                            style: ElevatedButton.styleFrom(
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              backgroundColor: BigSurColors.deepBlue,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            child: Text('History (${history.length})'),
                          ),
                        ),
                      ],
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

class _NumberField extends StatelessWidget {
  const _NumberField({
    required this.controller,
    required this.label,
    required this.fillColor,
    required this.borderColor,
    required this.onChanged,
  });

  final TextEditingController controller;
  final String label;
  final Color fillColor;
  final Color borderColor;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      keyboardType: const TextInputType.numberWithOptions(
        signed: true,
        decimal: true,
      ),
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: fillColor,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: BigSurColors.accentBlue,
            width: 1.5,
          ),
        ),
      ),
    );
  }
}
