// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class AppColors {
  // Primary Palette - More Premium & Deep
  static const Color primary = Color(0xFF00BFA5); // Deep Mint/Teal
  static const Color primaryLight = Color(0xFFE0F2F1);
  static const Color primaryDark = Color(0xFF00796B);
  
  static const Color secondary = Color(0xFF6C63FF); // Electric Indigo
  static const Color accent = Color(0xFF00D2FF); // Sky Blue Accent
  
  // Refined Pastels for Backgrounds/Cards
  static const Color mintGreen = Color(0xFFB9F6CA);
  static const Color lavender = Color(0xFFE8EAF6);
  static const Color skyBlue = Color(0xFF81D4FA);
  static const Color softWhite = Color(0xFFF8F9FA); // Premium off-white
  static const Color surface = Colors.white;

  // Accents
  static const Color peach = Color(0xFFFFCCBC);
  static const Color coral = Color(0xFFFF8A80);
  static const Color lilac = Color(0xFFE1BEE7);
  static const Color aqua = Color(0xFFB2EBF2);

  // Achievement Colors
  static const Color gold = Color(0xFFFFD700);
  static const Color silver = Color(0xFFCFD8DC);
  static const Color bronze = Color(0xFFFFAB91);

  // Text & UI
  static const Color darkText = Color(0xFF1A1A1A); // Almost black
  static const Color lightText = Color(0xFF607D8B); // Blue-grey text
  static const Color white = Colors.white;
  static const Color error = Color(0xFFFF5252);
  static const Color success = Color(0xFF00C853);

  // Glassmorphism Values
  static Color glassWhite = Colors.white.withOpacity(0.12);
  static Color glassBorder = Colors.white.withOpacity(0.2);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, accent],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient modernGradient = LinearGradient(
    colors: [secondary, Color(0xFF3F3D56)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient sunsetGradient = LinearGradient(
    colors: [Color(0xFFFF80AB), Color(0xFFFFB199)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient oceanGradient = LinearGradient(
    colors: [Color(0xFF4FACFE), Color(0xFF00F2FE)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient achievementGradient = LinearGradient(
    colors: [gold, Color(0xFFFFAB00)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient shimmerGradient = LinearGradient(
    colors: [Color(0xFFEBEBEB), Color(0xFFF4F4F4), Color(0xFFEBEBEB)],
    stops: const [0.1, 0.3, 0.4],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
