import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/lingoflow_colors.dart';

class LingoFlowTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: LingoFlowColors.primaryBlue,
      scaffoldBackgroundColor: LingoFlowColors.background,
      fontFamily: GoogleFonts.outfit().fontFamily,
      textTheme: GoogleFonts.outfitTextTheme().copyWith(
        displayLarge: const TextStyle(
          fontWeight: FontWeight.bold,
          color: LingoFlowColors.textMain,
        ),
        headlineMedium: const TextStyle(
          fontWeight: FontWeight.w600,
          color: LingoFlowColors.textMain,
        ),
      ),
      cardTheme: CardThemeData(
        color: LingoFlowColors.cardBackground,
        elevation: 2,
        shadowColor: Colors.black.withOpacity(0.05),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: LingoFlowColors.primaryBlue,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        ),
      ),
    );
  }
}
