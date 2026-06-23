import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/editor_screen.dart';

void main() {
  runApp(const CineFlow());
}

class CineFlow extends StatelessWidget {
  const CineFlow({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const EditorScreen(),
    );
  }
}