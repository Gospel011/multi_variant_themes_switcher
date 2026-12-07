import 'package:flutter/material.dart';
import 'package:multi_variant_themes_switcher/config/app_theme.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  AppThemeVariant _lightThemeVariant = AppThemeVariant.lightClassic;
  AppThemeVariant _darkThemeVariant = AppThemeVariant.darkClassic;

  ThemeMode get themeMode => _themeMode;

  AppThemeVariant getThemeVariant(Brightness brightness) {
    return (brightness == Brightness.light
        ? _lightThemeVariant
        : _darkThemeVariant);
  }

  ThemeData getBrightnessThemeFromVariant([
    Brightness brightness = Brightness.light,
  ]) {
    return AppTheme.getThemeFromVariant(
      variant: brightness == Brightness.light
          ? _lightThemeVariant
          : _darkThemeVariant,
    );
  }

  void updateBrightnessThemeVariant(AppThemeVariant variant) {
    if (variant.brightness == Brightness.light) {
      _lightThemeVariant = variant;
    } else {
      _darkThemeVariant = variant;
    }

    notifyListeners();
  }

  void toggleTheme({required Brightness currentBrightness}) {
    _themeMode = currentBrightness == Brightness.light
        ? ThemeMode.dark
        : ThemeMode.light;
    notifyListeners();
  }

  void useSystemTheme() {
    if (_themeMode == ThemeMode.system) return;
    _themeMode = ThemeMode.system;
    notifyListeners();
  }
}
