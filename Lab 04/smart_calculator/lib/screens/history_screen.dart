import 'package:material_ui/material_ui.dart';

import '../models/calculation.dart';
import '../state/calculator_state.dart';
import '../widgets/big_sur_style.dart';
import '../widgets/calculation_tile.dart';
import 'detail_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key, required this.state});

  final CalculatorState state;

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final TextEditingController _searchController = TextEditingController();
  Operation? _filterOp;
  HistorySortOrder _sortOrder = HistorySortOrder.newest;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Calculation> _applyFilters(List<Calculation> source) {
    final q = _searchController.text.trim().toLowerCase();
    final filtered = source.where((item) {
      final matchesOp = _filterOp == null || item.operation == _filterOp;
      final matchesQuery =
          q.isEmpty ||
          item.expression.toLowerCase().contains(q) ||
          item.formattedResult.toLowerCase().contains(q);
      return matchesOp && matchesQuery;
    }).toList();

    if (_sortOrder == HistorySortOrder.largest) {
      filtered.sort((a, b) => b.result.compareTo(a.result));
    } else {
      filtered.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    }
    return filtered;
  }

  Future<void> _openDetail(String id) async {
    final reuseTarget = await Navigator.push<Calculation>(
      context,
      MaterialPageRoute(
        builder: (_) => DetailScreen(id: id, state: widget.state),
      ),
    );
    if (reuseTarget != null && mounted) {
      Navigator.pop(context, reuseTarget);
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

  Future<void> _confirmClearAll(int count) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Clear All History'),
        content: Text(
          'Are you sure you want to delete all $count calculations?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              'Clear All',
              style: TextStyle(color: Theme.of(ctx).colorScheme.error),
            ),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      widget.state.clearHistory();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.state,
      builder: (context, _) {
        final isDark = widget.state.isDarkMode;
        final allHistory = widget.state.history;
        final filtered = _applyFilters(allHistory);
        final glassFieldBg = isDark
            ? const Color(0xFF232730).withValues(alpha: 0.78)
            : Colors.white.withValues(alpha: 0.72);
        final glassBorder = isDark
            ? Colors.white.withValues(alpha: 0.12)
            : Colors.white.withValues(alpha: 0.90);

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
                    'Calculation History',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '${filtered.length} records',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              actions: [
                IconButton(
                  tooltip: 'Sort: ${_sortOrder.label}',
                  onPressed: () => setState(() {
                    _sortOrder = _sortOrder == HistorySortOrder.newest
                        ? HistorySortOrder.largest
                        : HistorySortOrder.newest;
                  }),
                  icon: const Icon(
                    Icons.swap_vert,
                    color: BigSurColors.accentBlue,
                  ),
                ),
                IconButton(
                  tooltip: 'Toggle theme',
                  onPressed: widget.state.toggleDarkMode,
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
                    TextField(
                      controller: _searchController,
                      onChanged: (_) => setState(() {}),
                      decoration: InputDecoration(
                        hintText: 'Search expression or result...',
                        prefixIcon: const Icon(Icons.search),
                        filled: true,
                        fillColor: glassFieldBg,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(color: glassBorder),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(
                            color: BigSurColors.accentBlue,
                            width: 1.5,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          FilterChip(
                            selected: _filterOp == null,
                            onSelected: (_) => setState(() => _filterOp = null),
                            label: Text('All (${_sortOrder.label})'),
                          ),
                          ...Operation.values.map(
                            (op) => Padding(
                              padding: const EdgeInsets.only(left: 8),
                              child: FilterChip(
                                selected: _filterOp == op,
                                onSelected: (_) => setState(() {
                                  _filterOp = _filterOp == op ? null : op;
                                }),
                                label: Text(op.symbol),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Expanded(
                      child: filtered.isEmpty
                          ? Center(
                              child: Text(
                                allHistory.isEmpty
                                    ? 'No calculation history yet.'
                                    : 'No matching records found.',
                                style: TextStyle(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurfaceVariant,
                                ),
                              ),
                            )
                          : ListView.separated(
                              itemCount: filtered.length,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(height: 8),
                              itemBuilder: (context, index) {
                                final item = filtered[index];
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
                    ElevatedButton(
                      onPressed: allHistory.isEmpty
                          ? null
                          : () => _confirmClearAll(allHistory.length),
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        backgroundColor: glassFieldBg,
                        foregroundColor: Theme.of(context).colorScheme.error,
                        side: BorderSide(color: glassBorder),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text(
                        'Clear History',
                        style: TextStyle(fontWeight: FontWeight.w600),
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
