import 'package:flutter/material.dart';
import 'core/app_theme.dart';
import 'features/movie_picker/movie_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ac_azar',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const MovieScreen(),
    );
  }
}