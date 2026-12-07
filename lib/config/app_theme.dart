import 'package:flutter/material.dart';
import 'package:test_themes_switcher/config/app_colors.dart';

enum AppThemeVariant {
  lightClassic("Classic"),
  lightPeach("Peach"),
  lightMint("Mint"),

  darkClassic("Classic"),
  darkMidnight("Midnight"),
  darkForest("Dark forest");

  final String describe;
  AppThemeVariant(this.describe);

  static List<AppThemeVariant> get lightThemes => [
    AppThemeVariant.lightClassic,
    AppThemeVariant.lightPeach,
    AppThemeVariant.lightMint,
  ];

  static List<AppThemeVariant> get darkThemes => [
    AppThemeVariant.darkClassic,
    AppThemeVariant.darkMidnight,
    AppThemeVariant.darkForest,
  ];
}

class AppTheme {
  static List<ThemeData> get lightThemes => [
    lightTheme,
    lightPeachTheme,
    lightMintTheme,
  ];

  static List<ThemeData> get darkThemes => [
    darkTheme,
    darkMidnightTheme,
    darkForestTheme,
  ];

  static ThemeData _buildTheme({required ColorScheme colorScheme}) {
    return ThemeData(
      colorScheme: colorScheme,
      listTileTheme: ListTileThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(16),
        ),
      ),
    );
  }

  //* LIGHT THEMES

  // Classic light
  static ThemeData get lightTheme {
    return _buildTheme(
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

  static ThemeData get lightPeachTheme {
    return _buildTheme(
      colorScheme: ColorScheme.fromSeed(
        brightness: Brightness.light,
        seedColor: AppColors.peachCoral,
        surface: AppColors.peachCream,
        onSurface: AppColors.peachBrown,
        inverseSurface: AppColors.peachEspresso,
        surfaceContainer: AppColors.peachBlush,
        surfaceContainerHigh: AppColors.peachCoral,
      ),
    );
  }

  static ThemeData get lightMintTheme {
    return _buildTheme(
      colorScheme: ColorScheme.fromSeed(
        brightness: Brightness.light,
        seedColor: AppColors.mintJade,
        surface: AppColors.mintFrost,
        onSurface: AppColors.mintSlate,
        inverseSurface: AppColors.mintDeep,
        surfaceContainer: AppColors.mintLeaf,
        surfaceContainerHigh: AppColors.mintJade,
      ),
    );
  }

  //* DARK THEMES

  // Classic dark
  static ThemeData get darkTheme {
    return _buildTheme(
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

  static ThemeData get darkMidnightTheme {
    return _buildTheme(
      colorScheme: ColorScheme.fromSeed(
        brightness: Brightness.dark,
        seedColor: AppColors.midnightIndigo,
        surface: AppColors.midnightNavy,
        onSurface: AppColors.midnightMist,
        inverseSurface: AppColors.midnightStar,
        surfaceContainer: AppColors.midnightPeriwinkle,
        surfaceContainerHigh: AppColors.midnightIndigo,
      ),
    );
  }

  static ThemeData get darkForestTheme {
    return _buildTheme(
      colorScheme: ColorScheme.fromSeed(
        brightness: Brightness.dark,
        seedColor: AppColors.forestEmerald,
        surface: AppColors.forestNight,
        onSurface: AppColors.forestSage,
        inverseSurface: AppColors.forestMoss,
        surfaceContainer: AppColors.forestFern,
        surfaceContainerHigh: AppColors.forestEmerald,
      ),
    );
  }

  static ThemeData getThemeFromVariant({required AppThemeVariant variant}) {
    switch (variant) {
      case AppThemeVariant.lightClassic:
        return AppTheme.lightTheme;
      case AppThemeVariant.lightPeach:
        return AppTheme.lightPeachTheme;
      case AppThemeVariant.lightMint:
        return AppTheme.lightMintTheme;
      case AppThemeVariant.darkClassic:
        return AppTheme.darkTheme;
      case AppThemeVariant.darkForest:
        return AppTheme.darkForestTheme;
      case AppThemeVariant.darkMidnight:
        return AppTheme.darkMidnightTheme;
    }
  }
}
