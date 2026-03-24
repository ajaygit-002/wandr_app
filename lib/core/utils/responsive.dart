import 'package:flutter/material.dart';

/// Responsive breakpoints and helper methods for adaptive layouts.
class Responsive {
  Responsive._();

  // Breakpoints
  static const double _mobileMax = 600;
  static const double _tabletMax = 1024;

  /// Returns true if the screen is a mobile size.
  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width < _mobileMax;

  /// Returns true if the screen is tablet-sized.
  static bool isTablet(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    return w >= _mobileMax && w < _tabletMax;
  }

  /// Returns true if the screen is desktop.
  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= _tabletMax;

  /// Returns the number of grid columns for destinations.
  static int destinationColumns(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    if (w >= _tabletMax) return 3;
    if (w >= _mobileMax) return 2;
    return 1;
  }

  /// Responsive horizontal padding.
  static double horizontalPadding(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    if (w >= _tabletMax) return 48;
    if (w >= _mobileMax) return 32;
    return 16;
  }

  /// Featured card width relative to screen.
  static double featuredCardWidth(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    if (w >= _tabletMax) return 360;
    if (w >= _mobileMax) return 320;
    return w * 0.75;
  }

  /// Featured card height.
  static double featuredCardHeight(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    if (w >= _mobileMax) return 260;
    return 220;
  }

  /// Trending card width relative to screen.
  static double trendingCardWidth(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    if (w >= _tabletMax) return 300;
    if (w >= _mobileMax) return 280;
    return w * 0.65;
  }

  /// Space-aware value: returns mobile, tablet, or desktop value.
  static T value<T>(
    BuildContext context, {
    required T mobile,
    T? tablet,
    T? desktop,
  }) {
    final w = MediaQuery.sizeOf(context).width;
    if (w >= _tabletMax) return desktop ?? tablet ?? mobile;
    if (w >= _mobileMax) return tablet ?? mobile;
    return mobile;
  }
}
