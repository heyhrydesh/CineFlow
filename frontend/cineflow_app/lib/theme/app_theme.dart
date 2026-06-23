import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xff181818),

    colorScheme: const ColorScheme.dark(
      primary: Colors.blueAccent,
    ),
  );
}