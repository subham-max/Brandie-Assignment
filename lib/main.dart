import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/smart_post_screen.dart';

void main() {
  runApp(const SmartPostApp());
}

class SmartPostApp extends StatelessWidget {
  const SmartPostApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Post',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const SmartPostScreen(),
    );
  }
}