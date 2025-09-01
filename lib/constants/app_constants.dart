import 'package:flutter/material.dart';

class AppConstants {
  // Padding dan Margin
  static const double paddingXS = 4.0;
  static const double paddingS = 8.0;
  static const double paddingM = 16.0;
  static const double paddingL = 24.0;
  static const double paddingXL = 32.0;
  
  // Screen padding
  static const EdgeInsets screenPadding = EdgeInsets.symmetric(
    horizontal: paddingM,
    vertical: paddingL,
  );
  
  static const EdgeInsets cardPadding = EdgeInsets.all(paddingM);
  static const EdgeInsets sectionPadding = EdgeInsets.symmetric(
    horizontal: paddingM,
    vertical: paddingS,
  );
  
  // Border Radius
  static const double radiusS = 8.0;
  static const double radiusM = 12.0;
  static const double radiusL = 16.0;
  static const double radiusXL = 20.0;
  static const double radiusRound = 50.0;
  
  // Profile avatar
  static const double avatarSize = 80.0;
  static const double avatarRadius = radiusL;
  
  // Card dimensions
  static const double cardElevation = 4.0;
  static const double cardMinHeight = 120.0;
  static const double projectCardHeight = 140.0;
  static const double certificateCardHeight = 160.0;
  
  // Tab bar
  static const double tabBarHeight = 50.0;
  static const double tabIndicatorHeight = 3.0;
  static const EdgeInsets tabPadding = EdgeInsets.symmetric(
    horizontal: paddingL,
    vertical: paddingS,
  );
  
  // Social media icons
  static const double socialIconSize = 24.0;
  static const double socialButtonHeight = 56.0;
  static const double socialButtonWidth = 120.0;
  
  // Grid spacing
  static const double gridSpacing = 12.0;
  static const double gridRunSpacing = 12.0;
  static const int projectGridCrossAxisCount = 2;
  static const int certificateGridCrossAxisCount = 2;
  static const double gridAspectRatio = 1.2;
  
  // Animation durations
  static const Duration animationFast = Duration(milliseconds: 200);
  static const Duration animationMedium = Duration(milliseconds: 300);
  static const Duration animationSlow = Duration(milliseconds: 500);
  
  // Spacing between sections
  static const double sectionSpacing = 24.0;
  static const double subsectionSpacing = 16.0;
  static const double itemSpacing = 8.0;
  
  // Shadow
  static const List<BoxShadow> cardShadow = [
    BoxShadow(
      color: Colors.black26,
      offset: Offset(0, 2),
      blurRadius: 8.0,
      spreadRadius: 0,
    ),
  ];
  
  static const List<BoxShadow> lightShadow = [
    BoxShadow(
      color: Colors.black12,
      offset: Offset(0, 1),
      blurRadius: 4.0,
      spreadRadius: 0,
    ),
  ];
  
  // Breakpoints untuk responsive
  static const double mobileBreakpoint = 600.0;
  static const double tabletBreakpoint = 900.0;
  static const double desktopBreakpoint = 1200.0;
  
  // Max content width
  static const double maxContentWidth = 400.0;
  
  // Icon sizes
  static const double iconXS = 16.0;
  static const double iconS = 20.0;
  static const double iconM = 24.0;
  static const double iconL = 32.0;
  static const double iconXL = 48.0;
  
  // Line heights
  static const double lineHeightTight = 1.2;
  static const double lineHeightNormal = 1.4;
  static const double lineHeightRelaxed = 1.6;
}