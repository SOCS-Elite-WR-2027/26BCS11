import 'package:flutter/material.dart';

/// Accessible Material 3 design system for ZooTrail.
class ZooTrailTheme {
  static const Color forestGreen = Color(0xFF1B5E20);
  static const Color leafGreen = Color(0xFF2E7D32);
  static const Color canopyLight = Color(0xFFA5D6A7);
  static const Color earthAmber = Color(0xFF8D4E00);
  static const Color warmSand = Color(0xFFF6F4EE);
  static const Color deepSlate = Color(0xFF102016);

  static const double minTouchTarget = 48.0;
  static const double spaceXs = 4.0;
  static const double spaceSm = 8.0;
  static const double spaceMd = 16.0;
  static const double spaceLg = 24.0;
  static const double radiusMd = 16.0;

  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: forestGreen,
      brightness: Brightness.light,
      surface: warmSand,
      secondary: earthAmber,
    );
    return _baseTheme(scheme);
  }

  static ThemeData dark() {
    final scheme = ColorScheme.fromSeed(
      seedColor: canopyLight,
      brightness: Brightness.dark,
      surface: deepSlate,
      secondary: const Color(0xFFFFB74D),
    );
    return _baseTheme(scheme);
  }

  static ThemeData _baseTheme(ColorScheme scheme) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      visualDensity: VisualDensity.standard,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: scheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          side: BorderSide(color: scheme.outlineVariant),
        ),
        margin: const EdgeInsets.symmetric(vertical: spaceSm),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(minTouchTarget, minTouchTarget),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(minTouchTarget, minTouchTarget),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: spaceMd,
          vertical: 14,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 72,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        indicatorColor: scheme.secondaryContainer,
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(fontWeight: FontWeight.w700, height: 1.25),
        titleLarge: TextStyle(fontWeight: FontWeight.w700, height: 1.3),
        titleMedium: TextStyle(fontWeight: FontWeight.w600, height: 1.35),
        bodyLarge: TextStyle(fontSize: 16, height: 1.5),
        bodyMedium: TextStyle(fontSize: 14, height: 1.45),
      ),
    );
  }

  /// Returns [Duration.zero] when the platform requests reduced motion.
  static Duration motionDuration(BuildContext context, Duration normal) {
    final disable = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    return disable ? Duration.zero : normal;
  }
}
