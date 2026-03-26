import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primaryGradientStart = Color(0xFF6366f1); // Indigo
  static const Color primaryGradientEnd = Color(0xFF8b5cf6); // Purple
  
  // Secondary Colors
  static const Color accentColor = Color(0xFF06b6d4); // Cyan
  static const Color successColor = Color(0xFF10b981); // Green
  static const Color errorColor = Color(0xFFef4444); // Red
  static const Color warningColor = Color(0xFFf59e0b); // Amber

  // Neutral Colors
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color darkBackground = Color(0xFF0f172a); // Dark blue-gray
  static const Color surfaceColor = Color(0xFF1e293b); // Slightly lighter dark

  // Text Colors
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFFcbd5e1); // Light gray
  static const Color textHint = Color(0xFF94a3b8); // Medium gray

  // Background overlay colors
  static Color overlayLight = Colors.white.withOpacity(0.1);
  static Color overlayMedium = Colors.white.withOpacity(0.15);
  static Color overlapDark = Colors.white.withOpacity(0.05);

  // Border colors
  static Color borderColor = Colors.white.withOpacity(0.2);
  static Color focusBorderColor = const Color(0xFF6366f1).withOpacity(0.5);
}
