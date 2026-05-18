import "dart:ui";

import "package:flutter/material.dart";
import "package:google_fonts/google_fonts.dart";

class AppTheme {
  static const Color bgStart = Color(0xFF0E0E10);
  static const Color bgMiddle = Color(0xFF16311E);
  static const Color bgEnd = Color(0xFFB35A15);
  static const Color glassBorder = Color.fromRGBO(255, 255, 255, 0.2);
  static const double glassOpacity = 0.08;
  static const double blurSigma = 10;

  static ThemeData get darkTheme {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: Colors.black,
      textTheme: TextTheme(
        displayMedium: GoogleFonts.playfairDisplay(
          fontSize: 34,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
        titleLarge: GoogleFonts.playfairDisplay(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
        bodyLarge: GoogleFonts.poppins(
          fontSize: 16,
          color: Colors.white.withAlpha(235),
        ),
        bodyMedium: GoogleFonts.poppins(
          fontSize: 14,
          color: Colors.white.withAlpha(204),
        ),
      ),
    );
  }

  static ThemeData get lightTheme {
    final base = ThemeData.light(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: const Color(0xFFF8F4EC),
      textTheme: TextTheme(
        displayMedium: GoogleFonts.playfairDisplay(
          fontSize: 34,
          fontWeight: FontWeight.w700,
          color: const Color(0xFF1B1B1B),
        ),
        titleLarge: GoogleFonts.playfairDisplay(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: const Color(0xFF1B1B1B),
        ),
        bodyLarge: GoogleFonts.poppins(
          fontSize: 16,
          color: Colors.black.withAlpha(220),
        ),
        bodyMedium: GoogleFonts.poppins(
          fontSize: 14,
          color: Colors.black.withAlpha(180),
        ),
      ),
    );
  }

  static BoxDecoration gradientBackground(bool isDark) {
    return BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: isDark
            ? const [bgStart, bgMiddle, bgEnd]
            : const [Color(0xFFFFF7E8), Color(0xFFF2E6CB), Color(0xFFE6D3A3)],
      ),
    );
  }

  static Widget glassContainer({required Widget child, EdgeInsets? padding}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
        child: Container(
          padding: padding ?? const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(20),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: glassBorder),
            boxShadow: const [
              BoxShadow(
                color: Color.fromRGBO(0, 0, 0, 0.25),
                blurRadius: 16,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}
