import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'theme_config.dart';

/// Central theme definition for Revision 147.
/// Uses ThemeConfig for all styling - change colors, fonts, and spacing there!
/// See: theme_config.dart for CENTRALIZED UI CONFIGURATION
class AppTheme {
  // ── Color Aliases (for backward compatibility & convenience) ──────────
  static const Color background = ThemeConfig.backgroundColor;
  static const Color surface = ThemeConfig.surfaceColor;
  static const Color surfaceElevated = ThemeConfig.surfaceElevatedColor;
  static const Color border = ThemeConfig.borderColor;

  static const Color primary = ThemeConfig.primaryColor;
  static const Color primaryMuted = ThemeConfig.primaryMutedColor;
  static const Color success = ThemeConfig.successColor;
  static const Color warning = ThemeConfig.warningColor;
  static const Color danger = ThemeConfig.errorColor;

  static const Color textPrimary = ThemeConfig.textPrimaryColor;
  static const Color textSecondary = ThemeConfig.textSecondaryColor;
  static const Color textMuted = ThemeConfig.textMutedColor;

  // Stage colors for the three revision stages
  static const Color day1Color = ThemeConfig.day1StageColor;
  static const Color day4Color = ThemeConfig.day4StageColor;
  static const Color day7Color = ThemeConfig.day7StageColor;


  // ── Typography (using ThemeConfig) ─────────────────────────────────────
  static TextTheme get _textTheme {
    return TextTheme(
      // Display — used for large headers
      displayLarge: GoogleFonts.dmSerifDisplay(
        fontSize: ThemeConfig.displayLargeFontSize,
        fontWeight: ThemeConfig.displayLargeFontWeight,
        color: ThemeConfig.textPrimaryColor,
        letterSpacing: -0.5,
      ),
      displayMedium: GoogleFonts.dmSerifDisplay(
        fontSize: ThemeConfig.displayMediumFontSize,
        fontWeight: ThemeConfig.displayMediumFontWeight,
        color: ThemeConfig.textPrimaryColor,
      ),
      // Title — used for card headers and section titles
      titleLarge: GoogleFonts.dmSans(
        fontSize: ThemeConfig.titleLargeFontSize,
        fontWeight: ThemeConfig.titleLargeFontWeight,
        color: ThemeConfig.textPrimaryColor,
        letterSpacing: -0.2,
      ),
      titleMedium: GoogleFonts.dmSans(
        fontSize: ThemeConfig.titleMediumFontSize,
        fontWeight: ThemeConfig.titleMediumFontWeight,
        color: ThemeConfig.textPrimaryColor,
      ),
      titleSmall: GoogleFonts.dmSans(
        fontSize: ThemeConfig.titleSmallFontSize,
        fontWeight: ThemeConfig.titleSmallFontWeight,
        color: ThemeConfig.textSecondaryColor,
      ),
      // Body — used for content and notes
      bodyLarge: GoogleFonts.dmSans(
        fontSize: ThemeConfig.bodyLargeFontSize,
        fontWeight: ThemeConfig.bodyLargeFontWeight,
        color: ThemeConfig.textPrimaryColor,
      ),
      bodyMedium: GoogleFonts.dmSans(
        fontSize: ThemeConfig.bodyMediumFontSize,
        fontWeight: ThemeConfig.bodyMediumFontWeight,
        color: ThemeConfig.textSecondaryColor,
      ),
      bodySmall: GoogleFonts.dmSans(
        fontSize: ThemeConfig.bodySmallFontSize,
        fontWeight: ThemeConfig.bodySmallFontWeight,
        color: ThemeConfig.textMutedColor,
        letterSpacing: 0.3,
      ),
      // Label — used for chips, badges, buttons
      labelLarge: GoogleFonts.dmSans(
        fontSize: ThemeConfig.labelLargeFontSize,
        fontWeight: ThemeConfig.labelLargeFontWeight,
        color: ThemeConfig.textPrimaryColor,
        letterSpacing: 0.1,
      ),
      labelMedium: GoogleFonts.dmMono(
        fontSize: ThemeConfig.labelMediumFontSize,
        fontWeight: ThemeConfig.labelMediumFontWeight,
        color: ThemeConfig.textSecondaryColor,
        letterSpacing: 0.5,
      ),
    );
  }

  // ── Main ThemeData (using ThemeConfig) ──────────────────────────────────
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: ThemeConfig.backgroundColor,
      colorScheme: const ColorScheme.dark(
        primary: ThemeConfig.primaryColor,
        secondary: ThemeConfig.secondaryColor,
        surface: ThemeConfig.surfaceColor,
        error: ThemeConfig.errorColor,
        onPrimary: ThemeConfig.textPrimaryColor,
        onSecondary: ThemeConfig.backgroundColor,
        onSurface: ThemeConfig.textPrimaryColor,
        onError: ThemeConfig.textPrimaryColor,
      ),
      textTheme: _textTheme,

      // AppBar
      appBarTheme: AppBarTheme(
        backgroundColor: ThemeConfig.backgroundColor,
        elevation: ThemeConfig.appBarElevation,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.dmSerifDisplay(
          fontSize: 22,
          color: ThemeConfig.textPrimaryColor,
          fontWeight: FontWeight.w400,
        ),
        iconTheme: const IconThemeData(color: ThemeConfig.textSecondaryColor),
      ),

      // Cards
      cardTheme: CardThemeData(
        color: ThemeConfig.surfaceColor,
        elevation: ThemeConfig.cardElevation,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusMedium),
          side: const BorderSide(
            color: ThemeConfig.borderColor,
            width: ThemeConfig.borderWidth,
          ),
        ),
        margin: EdgeInsets.zero,
      ),

      // Input decoration
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: ThemeConfig.surfaceElevatedColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusSmall),
          borderSide: const BorderSide(color: ThemeConfig.borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusSmall),
          borderSide: const BorderSide(color: ThemeConfig.borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusSmall),
          borderSide: const BorderSide(
            color: ThemeConfig.primaryColor,
            width: ThemeConfig.focusedBorderWidth,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusSmall),
          borderSide: const BorderSide(color: ThemeConfig.errorColor),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: ThemeConfig.inputPaddingHorizontal,
          vertical: ThemeConfig.inputPaddingVertical,
        ),
        hintStyle: GoogleFonts.dmSans(
          color: ThemeConfig.textMutedColor,
          fontSize: 14,
        ),
        labelStyle: GoogleFonts.dmSans(
          color: ThemeConfig.textSecondaryColor,
          fontSize: 14,
        ),
      ),

      // Elevated button
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: ThemeConfig.primaryColor,
          foregroundColor: ThemeConfig.textPrimaryColor,
          elevation: ThemeConfig.buttonElevation,
          padding: const EdgeInsets.symmetric(
            horizontal: ThemeConfig.buttonPaddingHorizontal,
            vertical: ThemeConfig.buttonPaddingVertical,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusSmall),
          ),
          textStyle: GoogleFonts.dmSans(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // Text button
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: ThemeConfig.primaryColor,
          textStyle: GoogleFonts.dmSans(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),

      // Bottom navigation
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: ThemeConfig.surfaceColor,
        selectedItemColor: ThemeConfig.primaryColor,
        unselectedItemColor: ThemeConfig.textMutedColor,
        elevation: 0,
        type: BottomNavigationBarType.fixed,
      ),

      // Divider
      dividerTheme: const DividerThemeData(
        color: ThemeConfig.borderColor,
        thickness: 1,
        space: 0,
      ),

      // Checkbox
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return ThemeConfig.primaryColor;
          }
          return Colors.transparent;
        }),
        checkColor: WidgetStateProperty.all(ThemeConfig.textPrimaryColor),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusTiny),
        ),
        side: const BorderSide(
          color: ThemeConfig.borderColor,
          width: ThemeConfig.checkboxBorderWidth,
        ),
      ),

      // FloatingActionButton
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: ThemeConfig.primaryColor,
        foregroundColor: ThemeConfig.textPrimaryColor,
        elevation: ThemeConfig.fabElevation,
      ),
    );
  }
}
