import 'package:flutter/material.dart';
import 'package:test_themes_switcher/extensions/context_extensions.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  ThemeMode get themeMode => _themeMode;

  void toggleTheme(BuildContext context) {
    final brightness = context.colorScheme.brightness;

    _themeMode = brightness == Brightness.light
        ? ThemeMode.dark
        : ThemeMode.light;
    notifyListeners();
  }

  void useSystemTheme() {
    _themeMode = ThemeMode.system;
    notifyListeners();
  }
}
