import 'package:flutter/material.dart';

class AppColors {
  // Primary Blue Palette
  static const Color primary = Color(0xFF2563EB); // Bright blue
  static const Color primaryDark = Color(0xFF1D4ED8); // Deep blue
  static const Color primaryLight = Color(0xFF60A5FA); // Light blue
  static const Color accent = Color(0xFF0EA5E9); // Sky blue

  // Background Colors - Soft blue tints
  static const Color background = Color(0xFFF8FAFF); // Very light blue
  static const Color surface = Colors.white;
  static const Color surfaceBlue = Color(0xFFF1F5FF); // Light blue surface

  // Text Colors
  static const Color textPrimary = Color(0xFF1E293B);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textOnPrimary = Colors.white;
  static const Color textLight = Colors.white70;
  static const Color textBlue = Color(0xFF1E40AF);

  // Shadow Colors
  static const Color shadow = Color(0x0F000000);
  static const Color shadowLight = Color(0x0A000000);
  static const Color shadowBlue = Color(0x15256EEB);

  // Category Colors - Blue spectrum
  static const Color categoryElectronics = Color(0xFF06B6D4); // Cyan
  static const Color categoryFashion = Color(0xFF8B5CF6); // Purple-blue
  static const Color categoryHome = Color(0xFF0EA5E9); // Sky blue
  static const Color categorySports = Color(0xFF3B82F6); // Blue

  // Product Colors
  static const Color productPlaceholder = Color(0xFFEFF6FF); // Very light blue
  static const Color productPlaceholderIcon = Color(0xFF94A3B8);

  // Gradient Colors
  static const List<Color> primaryGradient = [
    Color(0xFF2563EB),
    Color(0xFF1D4ED8),
  ];

  static const List<Color> accentGradient = [
    Color(0xFF0EA5E9),
    Color(0xFF0284C7),
  ];

  static const List<Color> lightGradient = [
    Color(0xFF60A5FA),
    Color(0xFF3B82F6),
  ];
}