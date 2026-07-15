// =============================================================
// main.dart
// アプリの入口です。テーマ（色）を決めて、シミュレーション画面を表示します。
// =============================================================

import 'package:flutter/material.dart';

import 'sim/sim_screen.dart';

void main() {
  runApp(const SolarSystemApp());
}

class SolarSystemApp extends StatelessWidget {
  const SolarSystemApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ソーラー惑星',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.dark,
        ),
      ),
      home: const SimScreen(),
    );
  }
}
