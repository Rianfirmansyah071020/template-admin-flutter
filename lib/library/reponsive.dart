import 'package:flutter/material.dart';

class Responsive {
  // Breakpoints (standar modern)
  static const double mobileMax = 600;
  static const double tabletMax = 1024;
  static const double desktopMax = 1440;

  /// Get screen width
  static double width(BuildContext context) =>
      MediaQuery.of(context).size.width;

  /// Get screen height
  static double height(BuildContext context) =>
      MediaQuery.of(context).size.height;

  /// Device checks
  static bool isMobile(BuildContext context) => width(context) < mobileMax;

  static bool isTablet(BuildContext context) =>
      width(context) >= mobileMax && width(context) < tabletMax;

  static bool isDesktop(BuildContext context) => width(context) >= tabletMax;

  static bool isLargeDesktop(BuildContext context) =>
      width(context) >= desktopMax;

  /// Return value based on screen size
  static T value<T>({
    required BuildContext context,
    required T mobile,
    T? tablet,
    T? desktop,
    T? largeDesktop,
  }) {
    final w = width(context);

    if (w >= desktopMax && largeDesktop != null) {
      return largeDesktop;
    } else if (w >= tabletMax && desktop != null) {
      return desktop;
    } else if (w >= mobileMax && tablet != null) {
      return tablet;
    }
    return mobile;
  }
}
