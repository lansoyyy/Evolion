import 'package:evolion/core/theme/app_colors.dart';
import 'package:evolion/screens/home/home_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const EvolionApp());
}

class EvolionApp extends StatelessWidget {
  const EvolionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EVOLION',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.black,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.gold,
          brightness: Brightness.dark,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
