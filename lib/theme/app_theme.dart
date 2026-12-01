import 'package:flutter/material.dart';

class AppColors {
  static const Color primaryBlue = Color(0xFF1E6BB8);
  static const Color darkBlue = Color(0xFF0D3B66);
  static const Color accentBlue = Color(0xFF3FA9F5);
  static const Color lightBlue = Color(0xFFE6F2FB);
  static const Color warmGold = Color(0xFFF4A93C);
  static const Color textDark = Color(0xFF1A1A1A);
  static const Color textMuted = Color(0xFF7A8A99);
  static const Color background = Color(0xFFF7FAFC);
}

class AppTheme {
  static ThemeData get light => ThemeData(
        primaryColor: AppColors.primaryBlue,
        scaffoldBackgroundColor: AppColors.background,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.darkBlue,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
        ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primaryBlue,
          primary: AppColors.primaryBlue,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryBlue,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 22),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            textStyle: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
        ),
      );
}
