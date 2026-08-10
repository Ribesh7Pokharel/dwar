import 'package:flutter/material.dart';

/// Dwar brand tokens — deep indigo "gate at dusk" base with a marigold
/// accent (marigold garlands are hung at gates in Nepal during Tihar
/// as a symbol of protection — fitting for a gate-security product).
class AppColors {
  static const ink = Color(0xFF0F1329);
  static const ink2 = Color(0xFF1A2044);
  static const ink3 = Color(0xFF232B57);
  static const line = Color(0xFF323B72);
  static const marigold = Color(0xFFF0A438);
  static const marigoldDeep = Color(0xFFD9852A);
  static const sage = Color(0xFF7FAE8E);
  static const terracotta = Color(0xFFC15B4A);
  static const paper = Color(0xFFF3EFE6);
  static const muted = Color(0xFF9BA0C4);
  static const mutedDim = Color(0xFF6B7099);
}

class AppTheme {
  static ThemeData get dark {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.ink,
      fontFamily: 'Inter', // falls back to system sans if not bundled
      colorScheme: const ColorScheme.dark(
        primary: AppColors.marigold,
        secondary: AppColors.sage,
        surface: AppColors.ink2,
        error: AppColors.terracotta,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.ink,
        elevation: 0,
        foregroundColor: AppColors.paper,
        centerTitle: false,
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          fontFamily: 'Georgia',
          fontWeight: FontWeight.w600,
          color: AppColors.paper,
          fontSize: 26,
          height: 1.15,
        ),
        titleLarge: TextStyle(
          fontFamily: 'Georgia',
          fontWeight: FontWeight.w600,
          color: AppColors.paper,
          fontSize: 20,
        ),
        bodyMedium: TextStyle(
          color: AppColors.muted,
          fontSize: 14.5,
          height: 1.5,
        ),
        labelSmall: TextStyle(
          fontFamily: 'Courier',
          color: AppColors.mutedDim,
          fontSize: 11,
          letterSpacing: 0.6,
        ),
      ),
      cardColor: AppColors.ink2,
      dividerColor: AppColors.line,
    );
  }
}
