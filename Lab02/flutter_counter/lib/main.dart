import 'dart:async';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lab 02 - Flutter Counter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const CounterScreen(),
    );
  }
}

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  final String studentName = 'Đàm Huỳnh Hoài Nam';
  final String studentId = '24090022';

  int _counter = 0;
  Timer? _repeatTimer;

  void _increment() => setState(() => _counter++);
  void _decrement() {
    if (_counter > 0) {
      setState(() => _counter--);
    } else {
      _stopRepeat();
    }
  }

  void _reset() => setState(() => _counter = 0);

  void _startRepeat(VoidCallback action) {
    _stopRepeat();
    _repeatTimer = Timer.periodic(const Duration(milliseconds: 100), (_) {
      action();
    });
  }

  void _stopRepeat() {
    _repeatTimer?.cancel();
    _repeatTimer = null;
  }

  @override
  void dispose() {
    _stopRepeat();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab 02 - Flutter'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Hello World - Flutter',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                '$studentName - $studentId',
                style: const TextStyle(fontSize: 16, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 36),
              Text(
                '$_counter',
                style: const TextStyle(fontSize: 64, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onLongPressStart: _counter > 0 ? (_) => _startRepeat(_decrement) : null,
                    onLongPressEnd: (_) => _stopRepeat(),
                    onLongPressCancel: _stopRepeat,
                    child: FilledButton.tonal(
                      onPressed: _counter > 0 ? _decrement : null,
                      child: const Text('−', style: TextStyle(fontSize: 22)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  OutlinedButton(
                    onPressed: _reset,
                    child: const Text('Reset'),
                  ),
                  const SizedBox(width: 12),
                  GestureDetector(
                    onLongPressStart: (_) => _startRepeat(_increment),
                    onLongPressEnd: (_) => _stopRepeat(),
                    onLongPressCancel: _stopRepeat,
                    child: FilledButton(
                      onPressed: _increment,
                      child: const Text('+', style: TextStyle(fontSize: 22)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
