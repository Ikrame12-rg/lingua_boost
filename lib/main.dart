import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const LinguaBoostApp());
}

class LinguaBoostApp extends StatelessWidget {
  const LinguaBoostApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LinguaBoost',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      home: const HomeScreen(),
    );
  }
}
