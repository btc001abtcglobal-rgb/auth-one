import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFF1132D4);
  static const Color primaryLight = Color(0xFF4A5FE8);
  static const Color primaryDark = Color(0xFF0A1F9F);

  // Secondary Colors
  static const Color secondary = Color(0xFF9E9E9E);
  static const Color secondaryLight = Color(0xFFBDBDBD);
  static const Color secondaryDark = Color(0xFF757575);

  // Background Colors
  static const Color background = Color(0xFFF6F6F8);
  static const Color backgroundDark = Color(0xFF101322);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF1E1E2E);

  // Text Colors
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textLight = Color(0xFFFFFFFF);

  // Status Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFA726);
  static const Color error = Color(0xFFEF5350);
  static const Color info = Color(0xFF42A5F5);

  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient darkGradient = LinearGradient(
    colors: [primaryDark, primary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
