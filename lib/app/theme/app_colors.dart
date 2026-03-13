import 'package:flutter/material.dart';

/// DuoQueue color palette — Dark gaming theme (Appendix A)
/// Background: #0D1117, #161B22 | Accent: #C89B3C, #F0E6D2
class AppColors {
  AppColors._();

  // Background
  static const Color backgroundPrimary = Color(0xFF0D1117);
  static const Color backgroundSecondary = Color(0xFF161B22);
  static const Color backgroundElevated = Color(0xFF21262D);

  // Accent — League-inspired gold/amber
  static const Color accentGold = Color(0xFFC89B3C);
  static const Color accentLight = Color(0xFFF0E6D2);

  // Text
  static const Color textPrimary = Color(0xFFF0E6D2);
  static const Color textSecondary = Color(0xFF8B949E);
  static const Color textMuted = Color(0xFF6E7681);

  // Status
  static const Color success = Color(0xFF3FB950);
  static const Color error = Color(0xFFF85149);
  static const Color warning = Color(0xFFD29922);
}
