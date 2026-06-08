import 'package:flutter/material.dart';

extension ResponsiveUtilExtension on BuildContext {
  static const double _mobileBreakpoint = 600;
  static const double _tabletBreakpointMax = 1024;

  double get screenWidth => MediaQuery.sizeOf(this).width;
  double get screenHeight => MediaQuery.sizeOf(this).height;

  bool get isMobile => screenWidth < _mobileBreakpoint;
  bool get isTablet =>
      screenWidth >= _mobileBreakpoint && screenWidth < _tabletBreakpointMax;
  bool get isDesktop => screenWidth >= _tabletBreakpointMax;

  double responsiveFontSize({
    required double baseSize,
    double tabletIncrement = 2,
    double desktopIncrement = 4,
  }) {
    if (isMobile) return baseSize;
    if (isTablet) return baseSize + tabletIncrement;
    return baseSize + desktopIncrement;
  }

  double responsiveImageSize({
    required double baseSize,
    double tabletIncrement = 10,
    double desktopIncrement = 20,
  }) {
    if (isMobile) return baseSize;
    if (isTablet) return baseSize + tabletIncrement;
    return baseSize + desktopIncrement;
  }

  double responsiveRadius({
    required double baseSize,
    double tabletIncrement = 2,
    double desktopIncrement = 4,
  }) {
    if (isMobile) return baseSize;
    if (isTablet) return baseSize + tabletIncrement;
    return baseSize + desktopIncrement;
  }

  double responsiveSize({
    required double baseSize,
    double tabletIncrement = 4,
    double desktopIncrement = 8,
  }) {
    if (isMobile) return baseSize;
    if (isTablet) return baseSize + tabletIncrement;
    return baseSize + desktopIncrement;
  }

  EdgeInsets responsiveEdgeInsets({
    required double baseSize,
    double tabletIncrement = 4,
    double desktopIncrement = 8,
  }) {
    if (isMobile) return EdgeInsets.all(baseSize);
    if (isTablet) return EdgeInsets.all(baseSize + tabletIncrement);
    return EdgeInsets.all(baseSize + desktopIncrement);
  }

  SizedBox verticalSizedBox({
    required double baseSize,
    double tabletIncrement = 4,
    double desktopIncrement = 8,
  }) {
    double h = baseSize;
    if (isTablet) h += tabletIncrement;
    if (isDesktop) h += desktopIncrement;
    return SizedBox(height: h);
  }

  SizedBox horizontalSizedBox({
    required double baseSize,
    double tabletIncrement = 4,
    double desktopIncrement = 8,
  }) {
    double w = baseSize;
    if (isTablet) w += tabletIncrement;
    if (isDesktop) w += desktopIncrement;
    return SizedBox(width: w);
  }
}
