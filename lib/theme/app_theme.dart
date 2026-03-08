import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color background = Color(0xFF121212);
  static const Color stoneGray = Color(0xFF757575);
  static const Color textWhite = Color(0xFFE0E0E0);
  static const Color charcoal = Color(0xFF1E1E1E);

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,
      colorScheme: const ColorScheme.dark(
        primary: stoneGray,
        secondary: charcoal,
        background: background,
        surface: background,
        onBackground: textWhite,
        onSurface: textWhite,
      ),
      textTheme: GoogleFonts.interTextTheme().apply(
        bodyColor: textWhite,
        displayColor: textWhite,
      ),
      iconTheme: const IconThemeData(
        color: stoneGray,
        size: 24,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: background,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: stoneGray),
        titleTextStyle: TextStyle(
          color: textWhite,
          fontSize: 16,
          fontWeight: FontWeight.w400,
          letterSpacing: 2.0, // Minimalist spacing
        ),
      ),
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
    );
  }
}
