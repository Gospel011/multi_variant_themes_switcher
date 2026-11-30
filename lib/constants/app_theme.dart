import 'package:flutter/material.dart';
import 'package:test_themes_switcher/constants/app_colors.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        brightness: Brightness.light,
        seedColor: AppColors.gray,
        surface: AppColors.white,
        onSurface: AppColors.darkGray,
        inverseSurface: AppColors.black,
        surfaceContainer: AppColors.lightGray,
        surfaceContainerHigh: AppColors.gray,
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        brightness: Brightness.dark,
        seedColor: AppColors.gray,
        surface: AppColors.black,
        onSurface: AppColors.mediumGray,
        inverseSurface: AppColors.ash,
        surfaceContainer: AppColors.lightGray,
        surfaceContainerHigh: AppColors.gray,
      ),
    );
  }
}
