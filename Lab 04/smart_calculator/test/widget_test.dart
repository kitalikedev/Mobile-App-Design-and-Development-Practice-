import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smart_calculator/main.dart';
import 'package:smart_calculator/models/calculation.dart';
import 'package:smart_calculator/state/calculator_state.dart';

void main() {
  group('CalculatorState', () {
    test('arithmetic operations produce expected results', () {
      final state = CalculatorState();

      final add = state.evaluate(
        rawA: '10',
        rawB: '5',
        operation: Operation.add,
      );
      expect(add.error, isNull);
      expect(add.record!.formattedResult, '15');

      final sub = state.evaluate(
        rawA: '10',
        rawB: '5',
        operation: Operation.subtract,
      );
      expect(sub.record!.formattedResult, '5');

      final mul = state.evaluate(
        rawA: '10',
        rawB: '5',
        operation: Operation.multiply,
      );
      expect(mul.record!.formattedResult, '50');

      final div = state.evaluate(
        rawA: '10',
        rawB: '4',
        operation: Operation.divide,
      );
      expect(div.record!.formattedResult, '2.5');

      final neg = state.evaluate(
        rawA: '-3',
        rawB: '1.5',
        operation: Operation.add,
      );
      expect(neg.record!.formattedResult, '-1.5');

      final mod = state.evaluate(
        rawA: '10',
        rawB: '3',
        operation: Operation.modulo,
      );
      expect(mod.record!.formattedResult, '1');

      final pow = state.evaluate(
        rawA: '2',
        rawB: '3',
        operation: Operation.power,
      );
      expect(pow.record!.formattedResult, '8');

      expect(state.history.length, 7);
    });

    test('rejects empty, invalid, and division by zero without adding history', () {
      final state = CalculatorState();

      expect(
        state.evaluate(rawA: '', rawB: '5', operation: Operation.add).error,
        isNotNull,
      );
      expect(
        state.evaluate(rawA: 'abc', rawB: '5', operation: Operation.add).error,
        isNotNull,
      );
      expect(
        state.evaluate(rawA: '10', rawB: '0', operation: Operation.divide).error,
        isNotNull,
      );
      expect(
        state.evaluate(rawA: '10', rawB: '0', operation: Operation.modulo).error,
        isNotNull,
      );

      expect(state.history, isEmpty);
    });

    test('delete, clear, and dark mode update shared state', () {
      final state = CalculatorState();
      final first = state.evaluate(
        rawA: '25',
        rawB: '15',
        operation: Operation.add,
      ).record!;
      state.evaluate(rawA: '100', rawB: '20', operation: Operation.subtract);

      expect(state.history.length, 2);

      state.deleteCalculation(first.id);
      expect(state.history.length, 1);
      expect(state.getById(first.id), isNull);

      state.clearHistory();
      expect(state.history, isEmpty);

      expect(state.isDarkMode, isFalse);
      state.toggleDarkMode();
      expect(state.isDarkMode, isTrue);
    });
  });

  testWidgets('SmartCalculatorApp calculates, navigates, and reuses record', (
    tester,
  ) async {
    await tester.pumpWidget(const SmartCalculatorApp());

    final fields = find.byType(TextField);
    expect(fields, findsNWidgets(2));

    await tester.enterText(fields.at(0), '25');
    await tester.enterText(fields.at(1), '15');
    await tester.tap(find.text('=  Calculate'));
    await tester.pumpAndSettle();

    expect(find.text('= 40'), findsOneWidget);
    expect(find.text('History (1)'), findsOneWidget);

    await tester.tap(find.text('History (1)'));
    await tester.pumpAndSettle();
    expect(find.text('Calculation History'), findsOneWidget);

    await tester.tap(find.text('25 + 15'));
    await tester.pumpAndSettle();
    expect(find.text('Calculation Details'), findsOneWidget);

    await tester.tap(find.text('Reuse Calculation'));
    await tester.pumpAndSettle();
    expect(find.text('Smart Calculator'), findsOneWidget);
    expect(find.text('History (1)'), findsOneWidget);
  });
}
