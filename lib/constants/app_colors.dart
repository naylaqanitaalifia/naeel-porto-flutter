import 'package:flutter/material.dart';

class AppColors {
  // Gradient colors untuk background
  static const Color gradientStart = Color(0xFF1F2937); // Dark Blue
  static const Color gradientEnd = Color(0xFF111827); // Very Dark Blue
  
  // Background gradient
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      gradientStart,
      gradientEnd,
    ],
    stops: [0.0, 1.0],
  );
  
  // Card colors
  static const Color cardBackground = Color(0xFF2C3241);
  static const Color cardBackgroundLight = Color(0xFF374151); // Lighter gray
  
  // Text colors
  static const Color textPrimary = Color(0xFFFFFFFF); // White
  static const Color textSecondary = Color(0xFFD1D5DB); // Light gray
  static const Color textAccent = Color(0xFFFBBF24); // Yellow/Orange
  
  // Icon colors
  static const Color iconPrimary = Colors.white;
  static const Color iconSecondary = Color(0xFF9CA3AF);
  
  // Social media brand colors
  static const Color facebookBlue = Color(0xFF1877F2);
  static const Color githubDark = Color(0xFF181717);
  static const Color emailBlue = Color(0xFF3B82F6);
  static const Color figmaPurple = Color(0xFFA259FF);
  
  // Tab colors
  static const Color tabSelectedBackground = Color(0xFF4F46E5);
  static const Color tabUnselectedBackground = Color(0xFF2C3241);
  static const Color tabSelectedText = Colors.white;
  static const Color tabUnselectedText = Color(0xFF9CA3AF);
  
  // Project card colors
  static const Color projectCardBackground = Color(0xFF2D3748);
  static const Color projectCardHover = Color(0xFF4A5568);
  
  // Status colors
  static const Color successGreen = Color(0xFF10B981);
  static const Color warningYellow = Color(0xFFFBBF24);
  static const Color errorRed = Color(0xFFEF4444);
}
