import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'theme_config.dart';
import 'theme_provider.dart';

/// Central theme definition for Revision 147.
/// Uses ThemeConfig for all styling - change colors, fonts, and spacing there!
/// See: theme_config.dart for CENTRALIZED UI CONFIGURATION
class AppTheme {
  // ── Color Aliases (for backward compatibility & convenience) ──────────
    static Color get background => ThemeController.isDark
      ? ThemeConfig.backgroundDarkColor
      : ThemeConfig.backgroundColor;

    static Color get surface => ThemeController.isDark
      ? ThemeConfig.surfaceDarkColor
      : ThemeConfig.surfaceColor;

    static Color get surfaceElevated => ThemeController.isDark
      ? ThemeConfig.surfaceElevatedDarkColor
      : ThemeConfig.surfaceElevatedColor;

    static Color get border => ThemeController.isDark
      ? ThemeConfig.borderDarkColor
      : ThemeConfig.borderColor;

    static Color get primary => ThemeController.isDark
      ? ThemeConfig.primaryDarkColor
      : ThemeConfig.primaryColor;

    static Color get primaryMuted => ThemeController.isDark
      ? ThemeConfig.primaryMutedDarkColor
      : ThemeConfig.primaryMutedColor;

    static Color get success => ThemeController.isDark
      ? ThemeConfig.successDarkColor
      : ThemeConfig.successColor;

    static Color get warning => ThemeController.isDark
      ? ThemeConfig.warningDarkColor
      : ThemeConfig.warningColor;

    static Color get danger => ThemeController.isDark
      ? ThemeConfig.errorDarkColor
      : ThemeConfig.errorColor;

    static Color get textPrimary => ThemeController.isDark
      ? ThemeConfig.textPrimaryDarkColor
      : ThemeConfig.textPrimaryColor;

    static Color get textSecondary => ThemeController.isDark
      ? ThemeConfig.textSecondaryDarkColor
      : ThemeConfig.textSecondaryColor;

    static Color get textMuted => ThemeController.isDark
      ? ThemeConfig.textMutedDarkColor
      : ThemeConfig.textMutedColor;

    // Stage colors for the three revision stages
    static Color get day1Color => ThemeController.isDark
      ? ThemeConfig.day1StageDarkColor
      : ThemeConfig.day1StageColor;

    static Color get day4Color => ThemeController.isDark
      ? ThemeConfig.day4StageDarkColor
      : ThemeConfig.day4StageColor;

    static Color get day7Color => ThemeController.isDark
      ? ThemeConfig.day7StageDarkColor
      : ThemeConfig.day7StageColor;


  // ── Typography (using ThemeConfig) ─────────────────────────────────────
  static TextTheme _textTheme(bool isDark) {
    final textPrimary = isDark ? ThemeConfig.textPrimaryDarkColor : ThemeConfig.textPrimaryColor;
    final textSecondary = isDark ? ThemeConfig.textSecondaryDarkColor : ThemeConfig.textSecondaryColor;
    final textMuted = isDark ? ThemeConfig.textMutedDarkColor : ThemeConfig.textMutedColor;

    return TextTheme(
      // Display — used for large headers
      displayLarge: GoogleFonts.dmSerifDisplay(
        fontSize: ThemeConfig.displayLargeFontSize,
        fontWeight: ThemeConfig.displayLargeFontWeight,
        color: textPrimary,
        letterSpacing: -0.5,
      ),
      displayMedium: GoogleFonts.dmSerifDisplay(
        fontSize: ThemeConfig.displayMediumFontSize,
        fontWeight: ThemeConfig.displayMediumFontWeight,
        color: textPrimary,
      ),
      // Title — used for card headers and section titles
      titleLarge: GoogleFonts.dmSans(
        fontSize: ThemeConfig.titleLargeFontSize,
        fontWeight: ThemeConfig.titleLargeFontWeight,
        color: textPrimary,
        letterSpacing: -0.2,
      ),
      titleMedium: GoogleFonts.dmSans(
        fontSize: ThemeConfig.titleMediumFontSize,
        fontWeight: ThemeConfig.titleMediumFontWeight,
        color: textPrimary,
      ),
      titleSmall: GoogleFonts.dmSans(
        fontSize: ThemeConfig.titleSmallFontSize,
        fontWeight: ThemeConfig.titleSmallFontWeight,
        color: textSecondary,
      ),
      // Body — used for content and notes
      bodyLarge: GoogleFonts.dmSans(
        fontSize: ThemeConfig.bodyLargeFontSize,
        fontWeight: ThemeConfig.bodyLargeFontWeight,
        color: textPrimary,
      ),
      bodyMedium: GoogleFonts.dmSans(
        fontSize: ThemeConfig.bodyMediumFontSize,
        fontWeight: ThemeConfig.bodyMediumFontWeight,
        color: textSecondary,
      ),
      bodySmall: GoogleFonts.dmSans(
        fontSize: ThemeConfig.bodySmallFontSize,
        fontWeight: ThemeConfig.bodySmallFontWeight,
        color: textMuted,
        letterSpacing: 0.3,
      ),
      // Label — used for chips, badges, buttons
      labelLarge: GoogleFonts.dmSans(
        fontSize: ThemeConfig.labelLargeFontSize,
        fontWeight: ThemeConfig.labelLargeFontWeight,
        color: textPrimary,
        letterSpacing: 0.1,
      ),
      labelMedium: GoogleFonts.dmMono(
        fontSize: ThemeConfig.labelMediumFontSize,
        fontWeight: ThemeConfig.labelMediumFontWeight,
        color: textSecondary,
        letterSpacing: 0.5,
      ),
    );
  }

  // ── Main ThemeData (using ThemeConfig) ──────────────────────────────────
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: ThemeConfig.backgroundColor,
      colorScheme: ColorScheme.light(
        primary: ThemeConfig.primaryColor,
        secondary: ThemeConfig.secondaryColor,
        surface: ThemeConfig.surfaceColor,
        error: ThemeConfig.errorColor,
        onPrimary: ThemeConfig.textPrimaryColor,
        onSecondary: ThemeConfig.backgroundColor,
        onSurface: ThemeConfig.textPrimaryColor,
        onError: ThemeConfig.textPrimaryColor,
      ),
      textTheme: _textTheme(false),
      appBarTheme: AppBarTheme(
        backgroundColor: ThemeConfig.backgroundColor,
        elevation: ThemeConfig.appBarElevation,
        centerTitle: false,
        titleTextStyle: GoogleFonts.dmSerifDisplay(
          fontSize: 22,
          color: ThemeConfig.textPrimaryColor,
          fontWeight: FontWeight.w400,
        ),
        iconTheme: IconThemeData(color: ThemeConfig.textSecondaryColor),
      ),
      cardTheme: CardThemeData(
        color: ThemeConfig.surfaceColor,
        elevation: ThemeConfig.cardElevation,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusMedium),
          side:  BorderSide(
            color: ThemeConfig.borderColor,
            width: ThemeConfig.borderWidth,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: ThemeConfig.surfaceElevatedColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusSmall),
          borderSide: BorderSide(color: ThemeConfig.borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusSmall),
          borderSide: BorderSide(
            color: ThemeConfig.primaryColor,
            width: ThemeConfig.focusedBorderWidth,
          ),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: ThemeConfig.primaryColor,
          foregroundColor: ThemeConfig.textPrimaryColor,
          padding:  EdgeInsets.symmetric(
            horizontal: ThemeConfig.buttonPaddingHorizontal,
            vertical: ThemeConfig.buttonPaddingVertical,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusSmall),
          ),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: ThemeConfig.backgroundDarkColor,
      colorScheme: ColorScheme.dark(
        primary: ThemeConfig.primaryDarkColor,
        secondary: ThemeConfig.secondaryDarkColor,
        surface: ThemeConfig.surfaceDarkColor,
        error: ThemeConfig.errorDarkColor,
        onPrimary: ThemeConfig.textPrimaryDarkColor,
        onSecondary: ThemeConfig.backgroundDarkColor,
        onSurface: ThemeConfig.textPrimaryDarkColor,
        onError: ThemeConfig.textPrimaryDarkColor,
      ),
      textTheme: _textTheme(true),

      // AppBar
      appBarTheme: AppBarTheme(
        backgroundColor: ThemeConfig.backgroundDarkColor,
        elevation: ThemeConfig.appBarElevation,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.dmSerifDisplay(
          fontSize: 22,
          color: ThemeConfig.textPrimaryDarkColor,
          fontWeight: FontWeight.w400,
        ),
        iconTheme: IconThemeData(color: ThemeConfig.textSecondaryDarkColor),
      ),

      // Cards
      cardTheme: CardThemeData(
        color: ThemeConfig.surfaceDarkColor,
        elevation: ThemeConfig.cardElevation,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusMedium),
          side:  BorderSide(
            color: ThemeConfig.borderDarkColor,
            width: ThemeConfig.borderWidth,
          ),
        ),
        margin: EdgeInsets.zero,
      ),

      // Input decoration
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: ThemeConfig.surfaceElevatedDarkColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusSmall),
          borderSide:  BorderSide(color: ThemeConfig.borderDarkColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusSmall),
          borderSide:  BorderSide(color: ThemeConfig.borderDarkColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusSmall),
          borderSide:  BorderSide(
            color: ThemeConfig.primaryDarkColor,
            width: ThemeConfig.focusedBorderWidth,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ThemeConfig.borderRadiusSmall),
          borderSide:  BorderSide(color: ThemeConfig.errorDarkColor),
        ),
        contentPadding:  EdgeInsets.symmetric(
          horizontal: ThemeConfig.inputPaddingHorizontal,
          vertical: ThemeConfig.inputPaddingVertical,
        ),
        hintStyle: GoogleFonts.dmSans(
          color: ThemeConfig.textMutedDarkColor,
          fontSize: 14,
        ),
        labelStyle: GoogleFonts.dmSans(
          color: ThemeConfig.textSecondaryDarkColor,
          fontSize: 14,
        ),
      ),

      // Elevated button
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: ThemeConfig.primaryDarkColor,
          foregroundColor: ThemeConfig.textPrimaryDarkColor,
          elevation: ThemeConfig.buttonElevation,
          padding:  EdgeInsets.symmetric(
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
      bottomNavigationBarTheme:  BottomNavigationBarThemeData(
        backgroundColor: ThemeConfig.surfaceColor,
        selectedItemColor: ThemeConfig.primaryColor,
        unselectedItemColor: ThemeConfig.textMutedColor,
        elevation: 0,
        type: BottomNavigationBarType.fixed,
      ),

      // Divider
      dividerTheme:  DividerThemeData(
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
        side:  BorderSide(
          color: ThemeConfig.borderColor,
          width: ThemeConfig.checkboxBorderWidth,
        ),
      ),

      // FloatingActionButton
      floatingActionButtonTheme:  FloatingActionButtonThemeData(
        backgroundColor: ThemeConfig.primaryColor,
        foregroundColor: ThemeConfig.textPrimaryColor,
        elevation: ThemeConfig.fabElevation,
      ),
    );
  }
}
