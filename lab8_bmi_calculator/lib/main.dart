
import 'package:flutter/material.dart';
import 'bmi_calc_screen.dart';

void main() {
  runApp(const BmiApp());
}

class BmiApp extends StatelessWidget {
  const BmiApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF087E8B);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BMI Calculator',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
        ),
        scaffoldBackgroundColor: const Color(0xFFF2F5F5),
        fontFamily: 'Roboto',
      ),
      home: const BmiCalc(),
    );
  }
}
