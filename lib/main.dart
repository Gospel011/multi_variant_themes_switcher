import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_themes_switcher/config/app_theme.dart';
import 'package:test_themes_switcher/presentation/pages/home_page.dart';
import 'package:test_themes_switcher/providers/theme_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final (theme, darkTheme) = context.select(
      (ThemeProvider provider) => (
        provider.getBrightnessThemeFromVariant(),
        provider.getBrightnessThemeFromVariant(Brightness.dark),
      ),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Themes Switcher',
      themeMode: context.select((ThemeProvider provider) => provider.themeMode),
      theme: theme,
      darkTheme: darkTheme,
      home: HomePage(),
    );
  }
}
