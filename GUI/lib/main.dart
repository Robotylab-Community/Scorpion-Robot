import 'package:flutter/material.dart';

import 'features/dashboard/presentation/dashboard_screen.dart';
import 'core/constants/app_colors.dart';

void main() {
  runApp(const ScorpionRobotApp());
}

class ScorpionRobotApp extends StatelessWidget {
  const ScorpionRobotApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Scorpion Robot',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.cyan,
          secondary: AppColors.blue,
          surface: AppColors.panel,
        ),
        useMaterial3: true,
      ),
      home: const DashboardScreen(),
    );
  }
}
