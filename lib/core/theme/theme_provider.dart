import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Global controller to mirror the Riverpod state for convenience.
class ThemeController {
  static ThemeMode currentMode = ThemeMode.light;

  static bool get isDark => currentMode == ThemeMode.dark;

  static void setMode(ThemeMode m) {
    currentMode = m;
  }
}

/// Riverpod notifier to manage app theme mode.
class ThemeNotifier extends StateNotifier<ThemeMode> {
  ThemeNotifier() : super(ThemeMode.light) {
    ThemeController.setMode(state);
  }

  void toggle() {
    state = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    ThemeController.setMode(state);
  }

  void setMode(ThemeMode mode) {
    state = mode;
    ThemeController.setMode(state);
  }
}

final themeNotifierProvider = StateNotifierProvider<ThemeNotifier, ThemeMode>((ref) {
  return ThemeNotifier();
});
