import 'package:flutter/material.dart';
import 'package:test_themes_switcher/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Themes Switcher',
      home: HomePage(),
    );
  }
}
