import 'package:flutter/material.dart';
import 'package:test_themes_switcher/config/app_theme.dart';
import 'package:test_themes_switcher/extensions/context_extensions.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  AppThemeVariant _lightThemeVariant = AppThemeVariant.lightClassic;
  AppThemeVariant _darkThemeVariant = AppThemeVariant.darkClassic;

  ThemeMode get themeMode => _themeMode;

  AppThemeVariant getThemeVariant(BuildContext context) {
    final brightness = context.colorScheme.brightness;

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

  void updateBrightnessThemeVariant(
    Brightness brightness, {
    required AppThemeVariant variant,
  }) {
    if (brightness == Brightness.light) {
      _lightThemeVariant = variant;
    } else {
      _darkThemeVariant = variant;
    }

    notifyListeners();
  }

  void toggleTheme(BuildContext context) {
    final brightness = context.colorScheme.brightness;

    _themeMode = brightness == Brightness.light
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
