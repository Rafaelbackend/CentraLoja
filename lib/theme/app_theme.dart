import 'package:flutter/material.dart';

class AppColors {
  static const dark = Color(0xFF0A192F);
  static const darkCard = Color(0xFF112240);
  static const darkBorder = Color(0xFF1E3A5F);
  static const darkHover = Color(0xFF172D4D);
  static const purple = Color(0xFF6B21A8);
  static const purpleSoft = Color(0xFF7C3AED);
  static const lime = Color(0xFFBEF264);
  static const limeDark = Color(0xFFA3E635);
  static const textPrimary = Color(0xFFE6F1FF);
  static const textSecondary = Color(0xFF8892B0);
  static const textMuted = Color(0xFF4A5568);
  static const danger = Color(0xFFF87171);
}

class AppTheme {
  static ThemeData get theme => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.dark,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.purpleSoft,
          secondary: AppColors.lime,
          surface: AppColors.darkCard,
          onPrimary: AppColors.textPrimary,
          onSurface: AppColors.textPrimary,
        ),
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xF20A192F),
          foregroundColor: AppColors.textPrimary,
          elevation: 0,
          surfaceTintColor: Colors.transparent,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white.withOpacity(0.07),
          hintStyle: TextStyle(color: Colors.white.withOpacity(0.4)),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(999),
            borderSide: BorderSide(color: Colors.white.withOpacity(0.15)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(999),
            borderSide: BorderSide(color: Colors.white.withOpacity(0.15)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(999),
            borderSide: const BorderSide(color: AppColors.lime, width: 1.5),
          ),
        ),
        dividerColor: AppColors.darkBorder,
      );
}
