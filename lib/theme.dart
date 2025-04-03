import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WaletaniTheme {
  static const Color primaryColor = Color(0xFF005F56);
  static const Color accentColor = Color(0xFFFFD700);
  static const Color backgroundColor = Color(0xFFF5E6CC);
  static const Color darkBrown = Color(0xFF3E2723);

  static ThemeData get theme {
    final ColorScheme colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: primaryColor,
      onPrimary: Colors.white,
      secondary: accentColor,
      onSecondary: darkBrown,
      background: backgroundColor,
      onBackground: darkBrown,
      surface: Colors.white,
      onSurface: darkBrown,
      error: Colors.red,
      onError: Colors.white,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.background,
      textTheme: GoogleFonts.poppinsTextTheme().copyWith(
        headlineLarge: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: darkBrown),
        bodyLarge: TextStyle(fontSize: 16, color: darkBrown),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.primary,
        titleTextStyle: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold, color: colorScheme.onPrimary),
        iconTheme: IconThemeData(color: colorScheme.onPrimary),
        centerTitle: true,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.secondary,
          foregroundColor: colorScheme.onSecondary,
          textStyle: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        ),
      ),
    );
  }
}
