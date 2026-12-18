import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../models/calculation.dart';

enum HistorySortOrder {
  newest('Newest'),
  largest('Largest');

  const HistorySortOrder(this.label);
  final String label;
}

class CalculatorState extends ChangeNotifier {
  final List<Calculation> _history = [];
  bool _isDarkMode = false;
  int _nextId = 1;

  List<Calculation> get history => List.unmodifiable(_history);
  bool get isDarkMode => _isDarkMode;

  void toggleDarkMode() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  ({Calculation? record, String? error}) evaluate({
    required String rawA,
    required String rawB,
    required Operation operation,
  }) {
    final trimmedA = rawA.trim();
    final trimmedB = rawB.trim();

    if (trimmedA.isEmpty || trimmedB.isEmpty) {
      return (record: null, error: 'Please enter both numbers.');
    }

    final numA = double.tryParse(trimmedA);
    final numB = double.tryParse(trimmedB);

    if (numA == null || numB == null || !numA.isFinite || !numB.isFinite) {
      return (record: null, error: 'Invalid number format.');
    }

    if ((operation == Operation.divide || operation == Operation.modulo) &&
        numB == 0) {
      return (record: null, error: 'Cannot divide by zero.');
    }

    final double computed = switch (operation) {
      Operation.add => numA + numB,
      Operation.subtract => numA - numB,
      Operation.multiply => numA * numB,
      Operation.divide => numA / numB,
      Operation.modulo => numA % numB,
      Operation.power => math.pow(numA, numB).toDouble(),
    };

    if (!computed.isFinite) {
      return (record: null, error: 'Result is out of range.');
    }

    final record = Calculation(
      id: (_nextId++).toString(),
      numberA: numA,
      numberB: numB,
      operation: operation,
      result: computed,
      timestamp: DateTime.now(),
    );
    _history.insert(0, record);
    notifyListeners();
    return (record: record, error: null);
  }

  Calculation? getById(String id) {
    for (final item in _history) {
      if (item.id == id) return item;
    }
    return null;
  }

  void deleteCalculation(String id) {
    _history.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  void clearHistory() {
    _history.clear();
    notifyListeners();
  }
}
