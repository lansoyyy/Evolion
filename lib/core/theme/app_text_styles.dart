import 'package:evolion/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class AppTextStyles {
  static TextStyle bebas(double size, {Color color = AppColors.white}) {
    return GoogleFonts.bebasNeue(
      fontSize: size,
      color: color,
      height: 1.0,
      shadows: const [
        Shadow(color: Colors.black, offset: Offset(1, 3), blurRadius: 4),
      ],
    );
  }

  static TextStyle poppins(
    double size, {
    FontWeight weight = FontWeight.w500,
    Color color = AppColors.white,
    double? height,
  }) {
    return GoogleFonts.poppins(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
    );
  }

  static TextStyle montserrat(
    double size, {
    FontWeight weight = FontWeight.w500,
    Color color = AppColors.white,
    double? height,
    FontStyle style = FontStyle.normal,
  }) {
    return GoogleFonts.montserrat(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      fontStyle: style,
    );
  }

  static TextStyle inter(
    double size, {
    FontWeight weight = FontWeight.w500,
    Color color = AppColors.white,
    double? letterSpacing,
  }) {
    return GoogleFonts.inter(
      fontSize: size,
      fontWeight: weight,
      color: color,
      letterSpacing: letterSpacing,
    );
  }
}
