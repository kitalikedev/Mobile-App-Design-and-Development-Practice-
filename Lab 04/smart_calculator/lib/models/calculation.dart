enum Operation {
  add('+', 'Addition', 'Add two numbers (A + B)'),
  subtract('−', 'Subtraction', 'Subtract second from first (A − B)'),
  multiply('×', 'Multiplication', 'Multiply two numbers (A × B)'),
  divide('÷', 'Division', 'Divide first by second (A ÷ B, B ≠ 0)'),
  modulo('%', 'Modulo', 'Remainder of division (A % B, B ≠ 0)'),
  power('^', 'Power', 'Raise first to power of second (A ^ B)');

  const Operation(this.symbol, this.label, this.description);

  final String symbol;
  final String label;
  final String description;
}

class Calculation {
  Calculation({
    required this.id,
    required this.numberA,
    required this.numberB,
    required this.operation,
    required this.result,
    required this.timestamp,
  });

  final String id;
  final double numberA;
  final double numberB;
  final Operation operation;
  final double result;
  final DateTime timestamp;

  String get expression =>
      '${formatNumber(numberA)} ${operation.symbol} ${formatNumber(numberB)}';

  String get formattedResult => formatNumber(result);

  String get formattedTime {
    final h = timestamp.hour.toString().padLeft(2, '0');
    final m = timestamp.minute.toString().padLeft(2, '0');
    final s = timestamp.second.toString().padLeft(2, '0');
    return '$h:$m:$s';
  }

  static String formatNumber(double value) {
    if (value == 0) return '0';
    final fixed = value.toStringAsFixed(6);
    if (!fixed.contains('.')) return fixed;
    final trimmed = fixed
        .replaceFirst(RegExp(r'0+$'), '')
        .replaceFirst(RegExp(r'\.$'), '');
    return trimmed == '-0' ? '0' : trimmed;
  }
}
