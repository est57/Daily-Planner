import 'package:flutter/material.dart';

class AppTheme {
  // Palette: warm off-white + deep charcoal + terracotta accent
  static const Color bg = Color(0xFFF7F4F0);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color card = Color(0xFFFFF8F3);
  static const Color accent = Color(0xFFD4713A);
  static const Color accentLight = Color(0xFFF0C4A8);
  static const Color textPrimary = Color(0xFF1C1917);
  static const Color textSecondary = Color(0xFF78716C);
  static const Color divider = Color(0xFFE7E5E4);
  static const Color success = Color(0xFF4CAF84);
  static const Color warning = Color(0xFFF5A623);
  static const Color danger = Color(0xFFE05C5C);

  static const Color priorityLow = Color(0xFF4CAF84);
  static const Color priorityMed = Color(0xFFF5A623);
  static const Color priorityHigh = Color(0xFFE05C5C);

  static Color priorityColor(int p) {
    if (p == 0) return priorityLow;
    if (p == 2) return priorityHigh;
    return priorityMed;
  }

  static ThemeData get theme => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: bg,
        colorScheme: const ColorScheme.light(
          primary: accent,
          secondary: accentLight,
          surface: surface,
          onPrimary: Colors.white,
          onSurface: textPrimary,
        ),
        fontFamily: 'Georgia',
        appBarTheme: const AppBarTheme(
          backgroundColor: bg,
          elevation: 0,
          scrolledUnderElevation: 0,
          foregroundColor: textPrimary,
          titleTextStyle: TextStyle(
            fontFamily: 'Georgia',
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: textPrimary,
            letterSpacing: -0.3,
          ),
        ),
        cardTheme: CardTheme(
          color: surface,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: divider, width: 1),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: surface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: divider),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: divider),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: accent, width: 1.5),
          ),
          labelStyle: const TextStyle(color: textSecondary, fontSize: 14),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: accent,
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            textStyle: const TextStyle(
              fontFamily: 'Georgia',
              fontWeight: FontWeight.w600,
              fontSize: 15,
            ),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(foregroundColor: accent),
        ),
      );
}
