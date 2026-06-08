import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  AppTheme._();

  static const Color background = Color(0xFF000000);
  static const Color surface = Color(0xFF121212);
  static const Color primary = Color(0xFFE1306C);
  static const Color accent = Color(0xFF833AB4);
  static const Color gradientOrange = Color(0xFFF77737);
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF8E8E8E);
  static const Color divider = Color(0xFF262626);
  static const Color cardDark = Color(0xFF1A1A1A);
  static const Color storySeen = Color(0xFF363636);
  static const Color igBlue = Color(0xFF0095F6);

  static const Color transparent = Colors.transparent;
  static const Color textPrimary24 = Colors.white24;
  static const Color textPrimary54 = Colors.white54;
  static const Color textPrimary70 = Colors.white70;

  static const LinearGradient storyGradient = LinearGradient(
    colors: [accent, primary, gradientOrange],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: background,
    primaryColor: primary,
    colorScheme: const ColorScheme.dark(
      primary: primary,
      secondary: accent,
      background: background,
      surface: surface,
    ),
    textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
    appBarTheme: const AppBarTheme(
      backgroundColor: background,
      elevation: 0,
      centerTitle: false,
      iconTheme: IconThemeData(color: textPrimary),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: background,
      selectedItemColor: textPrimary,
      unselectedItemColor: textSecondary,
      showSelectedLabels: false,
      showUnselectedLabels: false,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
    ),
    dividerColor: divider,
  );
}
