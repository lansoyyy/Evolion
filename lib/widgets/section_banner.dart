import 'package:evolion/core/constants/breakpoints.dart';
import 'package:evolion/core/theme/app_colors.dart';
import 'package:evolion/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class SectionBanner extends StatelessWidget {
  const SectionBanner({
    super.key,
    required this.text,
    this.backgroundColor,
    this.gradient,
    this.backgroundImage,
    this.textSpans,
    this.height = 78,
    this.fontSize = 22,
  });

  final String text;
  final Color? backgroundColor;
  final Gradient? gradient;
  final String? backgroundImage;
  final List<InlineSpan>? textSpans;
  final double height;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = Breakpoints.isMobile(width);

    return Container(
      width: double.infinity,
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor,
        gradient: gradient,
        image: backgroundImage != null
            ? DecorationImage(
                image: AssetImage(backgroundImage!),
                fit: BoxFit.cover,
              )
            : null,
      ),
      alignment: Alignment.center,
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 40),
      child: textSpans != null && textSpans!.isNotEmpty
          ? RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: AppTextStyles.montserrat(
                  isMobile ? fontSize * 0.75 : fontSize,
                  weight: FontWeight.w600,
                  color: AppColors.white,
                ).copyWith(letterSpacing: -1.32),
                children: textSpans,
              ),
            )
          : Text(
              text,
              textAlign: TextAlign.center,
              style: AppTextStyles.montserrat(
                isMobile ? fontSize * 0.75 : fontSize,
                weight: FontWeight.w600,
                color: AppColors.white,
              ).copyWith(letterSpacing: fontSize >= 20 ? -1.32 : -0.96),
            ),
    );
  }
}
