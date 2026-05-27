import 'package:flutter/material.dart';

/// ═══════════════════════════════════════════════════════════════════════════
/// CENTRALIZED THEME CONFIGURATION
///
/// This is the SINGLE SOURCE OF TRUTH for all UI styling.
/// Change colors, fonts, sizes, and spacing here to instantly update the app.
/// ═══════════════════════════════════════════════════════════════════════════

class ThemeConfig {
  // ═══════════════════════════════════════════════════════════════════════
  // 🎨 LIGHT THEME COLORS (Professional + Clean)
  // ═══════════════════════════════════════════════════════════════════════

  /// Background (main app background)
  static const Color backgroundColor = Color(0xFFF7F8FA);

  /// Card / Surface
  static const Color surfaceColor = Color(0xFFFFFFFF);

  /// Elevated surfaces (slight contrast)
  static const Color surfaceElevatedColor = Color(0xFFF1F3F6);

  /// Borders & dividers
  static const Color borderColor = Color(0xFFE2E5EA);

  // ─────────────────────────────────────────────────────────────
  // PRIMARY COLORS (Professional Indigo)
  // ─────────────────────────────────────────────────────────────

  /// Primary brand color (calm + focus)
  static const Color primaryColor = Color(0xFF4F46E5); // Indigo

  /// Muted primary (background highlights)
  static const Color primaryMutedColor = Color(0xFFE0E7FF);

  /// Secondary accent (optional)
  static const Color secondaryColor = Color(0xFF06B6D4); // Cyan

  // ─────────────────────────────────────────────────────────────
  // STATUS COLORS
  // ─────────────────────────────────────────────────────────────

  static const Color successColor = Color(0xFF10B981); // Green
  static const Color warningColor = Color(0xFFF59E0B); // Amber
  static const Color errorColor = Color(0xFFEF4444); // Red

  // ─────────────────────────────────────────────────────────────
  // REVISION STAGES (Clear distinction)
  // ─────────────────────────────────────────────────────────────

  static const Color day1StageColor = Color(0xFF4F46E5); // Indigo
  static const Color day4StageColor = Color(0xFFF59E0B); // Amber
  static const Color day7StageColor = Color(0xFF10B981); // Green

  // ─────────────────────────────────────────────────────────────
  // TEXT COLORS (Readable + Professional)
  // ─────────────────────────────────────────────────────────────

  static const Color textPrimaryColor = Color(0xFF111827); // Near black
  static const Color textSecondaryColor = Color(0xFF6B7280); // Gray
  static const Color textMutedColor = Color(0xFF9CA3AF); // Light gray

  // ═══════════════════════════════════════════════════════════════
  // 📝 TYPOGRAPHY (Exo 2)
  // ═══════════════════════════════════════════════════════════════

  /// Use Exo 2 everywhere
  static const String displayFontFamily = 'Exo2';
  static const String bodyFontFamily = 'Exo2';
  static const String monoFontFamily = 'Exo2';

  // DISPLAY
  static const double displayLargeFontSize = 30.0;
  static const FontWeight displayLargeFontWeight = FontWeight.w600;

  static const double displayMediumFontSize = 24.0;
  static const FontWeight displayMediumFontWeight = FontWeight.w600;

  // TITLES
  static const double titleLargeFontSize = 18.0;
  static const FontWeight titleLargeFontWeight = FontWeight.w600;

  static const double titleMediumFontSize = 15.0;
  static const FontWeight titleMediumFontWeight = FontWeight.w500;

  static const double titleSmallFontSize = 13.0;
  static const FontWeight titleSmallFontWeight = FontWeight.w500;

  // BODY
  static const double bodyLargeFontSize = 15.0;
  static const FontWeight bodyLargeFontWeight = FontWeight.w400;

  static const double bodyMediumFontSize = 13.0;
  static const FontWeight bodyMediumFontWeight = FontWeight.w400;

  static const double bodySmallFontSize = 11.0;
  static const FontWeight bodySmallFontWeight = FontWeight.w400;

  // LABELS
  static const double labelLargeFontSize = 14.0;
  static const FontWeight labelLargeFontWeight = FontWeight.w600;

  static const double labelMediumFontSize = 12.0;
  static const FontWeight labelMediumFontWeight = FontWeight.w500;

  // ═══════════════════════════════════════════════════════════════════════
  // 📏 SPACING & SIZING - Change layout dimensions here
  // ═══════════════════════════════════════════════════════════════════════

  /// Border radius for cards and buttons
  static const double borderRadiusMedium = 12.0;

  /// Border radius for input fields and smaller components
  static const double borderRadiusSmall = 10.0;

  /// Border radius for checkbox and tiny elements
  static const double borderRadiusTiny = 4.0;

  /// Padding for large sections
  static const double paddingLarge = 24.0;

  /// Standard padding
  static const double paddingMedium = 16.0;

  /// Reduced padding
  static const double paddingSmall = 8.0;

  /// Horizontal padding for input fields
  static const double inputPaddingHorizontal = 16.0;

  /// Vertical padding for input fields
  static const double inputPaddingVertical = 14.0;

  /// Button padding horizontal
  static const double buttonPaddingHorizontal = 24.0;

  /// Button padding vertical
  static const double buttonPaddingVertical = 14.0;

  // ═══════════════════════════════════════════════════════════════════════
  // 🎭 COMPONENT STYLING - Visual properties for UI components
  // ═══════════════════════════════════════════════════════════════════════

  /// Border width for input fields and cards
  static const double borderWidth = 1.0;

  /// Focused border width (thicker when active)
  static const double focusedBorderWidth = 1.5;

  /// Checkbox border width
  static const double checkboxBorderWidth = 1.5;

  /// FAB elevation
  static const double fabElevation = 4.0;

  /// Button elevation
  static const double buttonElevation = 0.0;

  /// Card elevation
  static const double cardElevation = 0.0;

  /// AppBar elevation
  static const double appBarElevation = 0.0;

  // ═══════════════════════════════════════════════════════════════════════
  // 💡 HELPER GETTERS - Combine related values
  // ═══════════════════════════════════════════════════════════════════════

  /// Get stage color by revision stage index
  /// 0 = day1, 1 = day4, 2 = day7
  static Color getStageMeColor(int stageIndex) {
    switch (stageIndex) {
      case 0:
        return day1StageColor;
      case 1:
        return day4StageColor;
      case 2:
        return day7StageColor;
      default:
        return primaryColor;
    }
  }

  /// Get stage color by stage name
  static Color getStageColorByName(String stageName) {
    switch (stageName.toLowerCase()) {
      case 'day1':
        return day1StageColor;
      case 'day4':
        return day4StageColor;
      case 'day7':
        return day7StageColor;
      default:
        return primaryColor;
    }
  }

  /// EdgeInsets for card/button padding
  static EdgeInsets get cardPadding =>
      const EdgeInsets.symmetric(horizontal: paddingMedium, vertical: paddingMedium);

  /// EdgeInsets for input field padding
  static EdgeInsets get inputPadding => const EdgeInsets.symmetric(
        horizontal: inputPaddingHorizontal,
        vertical: inputPaddingVertical,
      );

  /// EdgeInsets for button padding
  static EdgeInsets get buttonPadding => const EdgeInsets.symmetric(
        horizontal: buttonPaddingHorizontal,
        vertical: buttonPaddingVertical,
      );

  // ═══════════════════════════════════════════════════════════════════════
  // 🎨 DARK THEME COLORS
  // ═══════════════════════════════════════════════════════════════════════

  static const Color backgroundDarkColor = Color(0xFF0C0C0F);
  static const Color surfaceDarkColor = Color(0xFF141417);
  static const Color surfaceElevatedDarkColor = Color(0xFF1C1C21);
  static const Color borderDarkColor = Color(0xFF2A2A32);

  static const Color primaryDarkColor = Color(0xFF6C63FF); // Soft violet
  static const Color primaryMutedDarkColor = Color(0xFF3D3875);
  static const Color secondaryDarkColor = Color(0xFF4ECDC4);

  static const Color successDarkColor = Color(0xFF4ECDC4);
  static const Color warningDarkColor = Color(0xFFFFBF69);
  static const Color errorDarkColor = Color(0xFFFF6B6B);

  static const Color day1StageDarkColor = Color(0xFF6C63FF);
  static const Color day4StageDarkColor = Color(0xFFFFBF69);
  static const Color day7StageDarkColor = Color(0xFF4ECDC4);

  static const Color textPrimaryDarkColor = Color(0xFFF0F0F5);
  static const Color textSecondaryDarkColor = Color(0xFF8888A0);
  static const Color textMutedDarkColor = Color(0xFF55556A);
}
