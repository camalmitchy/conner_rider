import 'package:flutter/material.dart';

const kNavy = Color(0xFF1A1A2E);
const kAccent = Color(0xFFE8593C);
const kOnline = Color(0xFF1D9E75);
const kOffline = Color(0xFF9E9E9E);
const kBackground = Color(0xFFF4F6F9);
const kSurface = Color(0xFFFFFFFF);
const kTextPrimary = Color(0xFF1A1A1A);
const kTextSecondary = Color(0xFF6B6B6B);
const kDanger = Color(0xFFE24B4A);

const kCardShadow = BoxShadow(blurRadius: 12, color: Color(0x0F000000));

// Built once at startup — never recreated on rebuild
final riderTheme = _buildTheme();

// Keep the function name for backward compat
ThemeData buildTheme() => riderTheme;

ThemeData _buildTheme() {
  return ThemeData(
    scaffoldBackgroundColor: kBackground,
    colorScheme: ColorScheme.fromSeed(seedColor: kAccent, primary: kAccent),
    fontFamily: 'Inter',
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontFamily: 'Poppins',
        fontWeight: FontWeight.w700,
        fontSize: 28,
        color: kTextPrimary,
      ),
      headlineMedium: TextStyle(
        fontFamily: 'Poppins',
        fontWeight: FontWeight.w700,
        fontSize: 24,
        color: kTextPrimary,
      ),
      headlineSmall: TextStyle(
        fontFamily: 'Poppins',
        fontWeight: FontWeight.w600,
        fontSize: 20,
        color: kTextPrimary,
      ),
      titleLarge: TextStyle(
        fontFamily: 'Poppins',
        fontWeight: FontWeight.w600,
        fontSize: 18,
        color: kTextPrimary,
      ),
      titleMedium: TextStyle(
        fontFamily: 'Poppins',
        fontWeight: FontWeight.w600,
        fontSize: 16,
        color: kTextPrimary,
      ),
      titleSmall: TextStyle(
        fontFamily: 'Poppins',
        fontWeight: FontWeight.w600,
        fontSize: 14,
        color: kTextPrimary,
      ),
      bodyLarge: TextStyle(
        fontFamily: 'Inter',
        fontWeight: FontWeight.w400,
        fontSize: 16,
        color: kTextPrimary,
      ),
      bodyMedium: TextStyle(
        fontFamily: 'Inter',
        fontWeight: FontWeight.w400,
        fontSize: 14,
        color: kTextPrimary,
      ),
      bodySmall: TextStyle(
        fontFamily: 'Inter',
        fontWeight: FontWeight.w400,
        fontSize: 12,
        color: kTextSecondary,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: kAccent,
        foregroundColor: kSurface,
        minimumSize: const Size(double.infinity, 52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: const TextStyle(
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
        elevation: 0, // removes shadow computation on every frame
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: kSurface,
      floatingLabelStyle: const TextStyle(color: kAccent),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: kAccent, width: 1.5),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
      ),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    ),
    // Disable splash/highlight effects — faster tap response
    splashFactory: NoSplash.splashFactory,
    useMaterial3: true,
  );
}
