import 'package:flutter/material.dart';
import 'package:task_app/core/style/app_colors.dart';

class AppTheme {
  static ThemeData darkTheme() {
    return ThemeData(
      colorScheme: ColorScheme.dark(
        primary: AppColorsDark.primaryColor,
        onPrimary: AppColorsDark.background,
        surface: AppColorsDark.background,
        onSurface: AppColorsDark.onPrimary,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColorsDark.background.withAlpha(100),
        foregroundColor: AppColorsDark.onPrimary,
        titleTextStyle: TextStyle(
          color: AppColorsDark.onPrimary,
          fontSize: 26,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
  static ThemeData lightTheme() {
    return ThemeData(
      colorScheme: ColorScheme.dark(
        primary: AppColorsLight.primaryColor,
        onPrimary: AppColorsLight.background,
        surface: AppColorsLight.background,
        onSurface: AppColorsLight.onPrimary,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColorsLight.primaryColor,
        foregroundColor: AppColorsLight.background,
        titleTextStyle: TextStyle(
          color: AppColorsLight.background,
          fontSize: 26,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
