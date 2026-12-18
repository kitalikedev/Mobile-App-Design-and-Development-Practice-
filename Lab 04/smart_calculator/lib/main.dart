import 'package:material_ui/material_ui.dart';

import 'screens/calculator_screen.dart';
import 'state/calculator_state.dart';
import 'widgets/big_sur_style.dart';

void main() {
  runApp(const SmartCalculatorApp());
}

class SmartCalculatorApp extends StatefulWidget {
  const SmartCalculatorApp({super.key});

  @override
  State<SmartCalculatorApp> createState() => _SmartCalculatorAppState();
}

class _SmartCalculatorAppState extends State<SmartCalculatorApp> {
  final CalculatorState _state = CalculatorState();

  @override
  void dispose() {
    _state.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const lightScheme = ColorScheme.light(
      primary: BigSurColors.accentBlue,
      onPrimary: Colors.white,
      primaryContainer: Color(0xFFD6ECFF),
      secondary: BigSurColors.deepBlue,
      surface: Colors.white,
      onSurface: Color(0xFF0F172A),
      onSurfaceVariant: Color(0xFF475569),
    );

    const darkScheme = ColorScheme.dark(
      primary: BigSurColors.accentBlue,
      onPrimary: Colors.white,
      primaryContainer: BigSurColors.deepBlue,
      secondary: Color(0xFF64B5F6),
      surface: Color(0xFF1B1E24),
      onSurface: Color(0xFFF1F5F9),
      onSurfaceVariant: Color(0xFF94A3B8),
    );

    return ListenableBuilder(
      listenable: _state,
      builder: (context, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Lab 4.1 - Smart Calculator',
          themeMode: _state.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          theme: ThemeData(useMaterial3: true, colorScheme: lightScheme),
          darkTheme: ThemeData(useMaterial3: true, colorScheme: darkScheme),
          home: CalculatorScreen(state: _state),
        );
      },
    );
  }
}
