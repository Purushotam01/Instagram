import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:reel/core/theme/app_theme.dart';

abstract class AppTextStyle {
  AppTextStyle._();

  static TextStyle get logoLarge => GoogleFonts.grandHotel(
        color: AppTheme.textPrimary,
        fontSize: 52,
        fontWeight: FontWeight.w400,
      );

  static TextStyle get logoMedium => GoogleFonts.grandHotel(
        color: AppTheme.textPrimary,
        fontSize: 32,
        fontWeight: FontWeight.w400,
      );

  static TextStyle get headlineBold => const TextStyle(
        color: AppTheme.textPrimary,
        fontSize: 18,
        fontWeight: FontWeight.w700,
      );

  static TextStyle get titleSemiBold => const TextStyle(
        color: AppTheme.textPrimary,
        fontSize: 14,
        fontWeight: FontWeight.w700,
      );

  static TextStyle get labelSemiBold => const TextStyle(
        color: AppTheme.textPrimary,
        fontSize: 13,
        fontWeight: FontWeight.w600,
      );

  static TextStyle get body => const TextStyle(
        color: AppTheme.textPrimary,
        fontSize: 13,
      );

  static TextStyle get bodySmall => const TextStyle(
        color: AppTheme.textPrimary,
        fontSize: 12,
      );

  static TextStyle get caption => const TextStyle(
        color: AppTheme.textPrimary,
        fontSize: 11,
      );

  static TextStyle get muted => const TextStyle(
        color: AppTheme.textPrimary54,
        fontSize: 13,
      );

  static TextStyle get mutedSmall => const TextStyle(
        color: AppTheme.textSecondary,
        fontSize: 13,
      );

  static TextStyle get hint => const TextStyle(
        color: AppTheme.textSecondary,
        fontSize: 14,
      );

  static TextStyle get metaLabel => const TextStyle(
        color: AppTheme.textPrimary70,
        fontSize: 13,
      );

  static TextStyle get buttonPrimary => GoogleFonts.inter(
        color: AppTheme.textPrimary,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      );

  static TextStyle get statCount => const TextStyle(
        color: AppTheme.textPrimary,
        fontSize: 18,
        fontWeight: FontWeight.w700,
      );

  static TextStyle get statLabel => const TextStyle(
        color: AppTheme.textPrimary,
        fontSize: 12,
      );
}
