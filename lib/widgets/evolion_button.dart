import 'package:evolion/core/theme/app_colors.dart';
import 'package:evolion/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class EvolionButton extends StatelessWidget {
  const EvolionButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.width,
    this.fontSize = 15,
    this.padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
  });

  final String label;
  final VoidCallback onPressed;
  final double? width;
  final double fontSize;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Material(
        color: AppColors.gold,
        borderRadius: BorderRadius.circular(3),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(3),
          child: Padding(
            padding: padding,
            child: Center(
              child: Text(
                label,
                style: AppTextStyles.poppins(
                  fontSize,
                  weight: FontWeight.w600,
                  color: AppColors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class EvolionOutlinedButton extends StatelessWidget {
  const EvolionOutlinedButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.width,
    this.borderColor = AppColors.gold,
    this.fontSize = 15,
    this.padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
  });

  final String label;
  final VoidCallback onPressed;
  final double? width;
  final Color borderColor;
  final double fontSize;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(3),
          child: Container(
            padding: padding,
            decoration: BoxDecoration(
              border: Border.all(color: borderColor, width: borderColor == AppColors.goldLight ? 2 : 1),
              borderRadius: BorderRadius.circular(3),
            ),
            alignment: Alignment.center,
            child: Text(
              label,
              style: AppTextStyles.poppins(
                fontSize,
                weight: FontWeight.w600,
                color: AppColors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
