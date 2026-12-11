import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ZenVoltColors {
  static const Color goldenYellow = Color(0xFFF5C842);
  static const Color coralRed = Color(0xFFE94B55);
  static const Color darkCharcoal = Color(0xFF292638);
  static const Color darkCard = Color(0xFF393447);
  static const Color lightCream = Color(0xFFF7F4EA);
  static const Color warmCream = Color(0xFFFFF0C2);
  static const Color lavender = Color(0xFFB9A0CE);
  static const Color white = Color(0xFFFFFFFF);
  static const Color emeraldSuccess = Color(0xFF236B4E);
  static const Color emeraldDark = Color(0xFF4CAF82);
}

class ZenVoltTheme {
  static ThemeData light() {
    final baseText = GoogleFonts.manropeTextTheme();

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: ZenVoltColors.lightCream,
      colorScheme: const ColorScheme.light(
        primary: ZenVoltColors.goldenYellow,
        onPrimary: ZenVoltColors.darkCharcoal,
        primaryContainer: ZenVoltColors.warmCream,
        onPrimaryContainer: ZenVoltColors.darkCharcoal,
        secondary: ZenVoltColors.lavender,
        onSecondary: ZenVoltColors.darkCharcoal,
        surface: ZenVoltColors.white,
        onSurface: ZenVoltColors.darkCharcoal,
        error: ZenVoltColors.coralRed,
        onError: ZenVoltColors.white,
      ),
      cardTheme: CardThemeData(
        color: ZenVoltColors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Color(0xFFE2DCCB)),
        ),
      ),
      textTheme: baseText.copyWith(
        displaySmall: GoogleFonts.sofiaSansSemiCondensed(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          color: ZenVoltColors.darkCharcoal,
        ),
        headlineSmall: GoogleFonts.sofiaSansSemiCondensed(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: ZenVoltColors.darkCharcoal,
        ),
        titleMedium: GoogleFonts.manrope(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: ZenVoltColors.darkCharcoal,
        ),
        bodyMedium: GoogleFonts.manrope(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: ZenVoltColors.darkCharcoal,
        ),
      ),
    );
  }

  static ThemeData dark() {
    final baseText = GoogleFonts.manropeTextTheme(ThemeData.dark().textTheme);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: ZenVoltColors.darkCharcoal,
      colorScheme: const ColorScheme.dark(
        primary: ZenVoltColors.goldenYellow,
        onPrimary: ZenVoltColors.darkCharcoal,
        primaryContainer: Color(0xFF4D3F18),
        onPrimaryContainer: ZenVoltColors.warmCream,
        secondary: ZenVoltColors.lavender,
        onSecondary: ZenVoltColors.darkCharcoal,
        surface: ZenVoltColors.darkCard,
        onSurface: ZenVoltColors.white,
        error: ZenVoltColors.coralRed,
        onError: Color(0xFF1E1B29),
      ),
      cardTheme: CardThemeData(
        color: ZenVoltColors.darkCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Color(0xFF4E4860)),
        ),
      ),
      textTheme: baseText.copyWith(
        displaySmall: GoogleFonts.sofiaSansSemiCondensed(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          color: ZenVoltColors.white,
        ),
        headlineSmall: GoogleFonts.sofiaSansSemiCondensed(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: ZenVoltColors.white,
        ),
        titleMedium: GoogleFonts.manrope(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: ZenVoltColors.white,
        ),
        bodyMedium: GoogleFonts.manrope(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: ZenVoltColors.lightCream,
        ),
      ),
    );
  }
}
