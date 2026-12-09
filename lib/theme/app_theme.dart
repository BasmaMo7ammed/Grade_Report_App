import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF174C39);
  static const Color secondary = Color(0xFF4C9D7D);
  static const Color mint = Color(0xFFD9F0E4);
  static const Color background = Color(0xFFF7F4EC);
  static const Color coral = Color(0xFFFF7959);
  static const Color textDark = Color(0xFF1D2B25);
  static const Color textLight = Color(0xFF7C8982);
  static const Color white = Colors.white;
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primary,
        secondary: AppColors.secondary,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textDark,
        elevation: 0,
      ),
      fontFamily: 'Roboto',
    );
  }
}
