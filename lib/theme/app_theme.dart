import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.light(
          primary: AppColors.gray6,
          surface: AppColors.white,
          onSurface: AppColors.gray6,
          outline: AppColors.gray6,
        ),
        textTheme: TextTheme(
          headlineLarge: GoogleFonts.patrickHand(
            fontSize: 36,
            height: 28 / 36,
            color: AppColors.gray6,
            letterSpacing: 0,
          ),
          headlineMedium: GoogleFonts.patrickHand(
            fontSize: 28,
            height: 1.2,
            color: AppColors.gray6,
            letterSpacing: 0,
          ),
          titleLarge: GoogleFonts.patrickHand(
            fontSize: 22,
            height: 28 / 22,
            color: AppColors.gray6,
            letterSpacing: 0,
          ),
          bodyLarge: GoogleFonts.patrickHand(
            fontSize: 16,
            height: 1,
            color: AppColors.gray6,
            letterSpacing: 0.32,
          ),
          bodyMedium: GoogleFonts.patrickHand(
            fontSize: 16,
            height: 1,
            color: AppColors.gray3,
            letterSpacing: 0.32,
          ),
          labelLarge: GoogleFonts.patrickHand(
            fontSize: 16,
            height: 20 / 16,
            color: AppColors.gray6,
            letterSpacing: 2,
          ),
          labelSmall: GoogleFonts.patrickHand(
            fontSize: 14,
            height: 18 / 14,
            color: AppColors.gray6,
            letterSpacing: 0.28,
          ),
        ),
      );
}
