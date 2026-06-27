import 'package:flutter/material.dart';

abstract final class AppColors {
  static const Color black = Color(0xFF000000);
  static const Color white = Color(0xFFFFFFFF);
  static const Color gold = Color(0xFFA9824B);
  static const Color goldLight = Color(0xFFC8A96A);
  static const Color offWhite = Color(0xFFF4F4F2);
  static const Color offWhiteAlt = Color(0xFFF3F2F0);
  static const Color darkText = Color(0xFF2B2A28);
  static const Color darkText85 = Color(0xD9080705);
  static const Color dividerGray = Color(0xFFB0B0B0);
  static const Color tickerBrown = Color(0xFF765B34);
  static const Color navOverlay = Color(0xCC000000);

  static const Color darkGradientStart = Color(0xFF050505);
  static const Color darkGradientEnd = Color(0xFF6B6B6B);

  static const LinearGradient darkSectionGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [darkGradientStart, darkGradientEnd],
    stops: [0.77, 1.0],
  );

  static const LinearGradient membershipDarkGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF16212C), Color(0xFF496E92)],
    stops: [0.63, 1.0],
  );

  static const LinearGradient membershipPurpleGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF221924), Color(0xFF82608A)],
    stops: [0.59, 1.0],
  );

  static const LinearGradient peptidesGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFF080705), Color(0xFF6E4645)],
    stops: [0.88, 1.0],
  );

  static const LinearGradient goldBannerGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [gold, Color(0xFF43341E)],
    stops: [0.92, 0.99],
  );
}
