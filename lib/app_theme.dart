
import 'package:flutter/material.dart';

class AppTheme {
  static const Color navy = Color(0xFF0A1B35);
  static const Color gold = Color(0xFFD6AD58);
  static const Color ivory = Color(0xFFF4F0E7);
  static const Color cardColor = Color(0xFF17304F);

  static ThemeData get theme {
    return ThemeData(
      primaryColor: navy,
      scaffoldBackgroundColor: navy,
      cardColor: cardColor,
      colorScheme: const ColorScheme.dark(
        primary: gold,
        secondary: gold,
        surface: cardColor,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: navy,
        foregroundColor: gold,
        elevation: 0,
        centerTitle: true,
      ),
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: ivory),
        bodyMedium: TextStyle(color: ivory),
        titleLarge: TextStyle(
          color: gold,
          fontWeight: FontWeight.bold,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: gold,
          foregroundColor: navy,
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 14,
          ),
        ),
      ),
      cardTheme: CardTheme(
        color: cardColor,
        elevation: 3,
        margin: EdgeInsets.all(8),
      ),
    );
  }
}