import 'package:evolion/core/theme/app_colors.dart';
import 'package:evolion/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class EvolionLogo extends StatelessWidget {
  const EvolionLogo({
    super.key,
    this.compact = false,
    this.light = true,
  });

  final bool compact;
  final bool light;

  @override
  Widget build(BuildContext context) {
    final textColor = light ? AppColors.white : AppColors.darkText;

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: compact ? 56 : 80,
          height: compact ? 56 : 81,
          decoration: BoxDecoration(
            color: AppColors.gold.withValues(alpha: 0.15),
            border: Border.all(color: AppColors.gold, width: 1.5),
            borderRadius: BorderRadius.circular(4),
          ),
          alignment: Alignment.center,
          child: Icon(
            Icons.pets,
            color: AppColors.gold,
            size: compact ? 28 : 40,
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'E V O L I O N',
              style: AppTextStyles.poppins(
                compact ? 24 : 36,
                weight: FontWeight.w500,
                color: textColor,
              ),
            ),
            if (!compact) ...[
              const SizedBox(height: 2),
              Row(
                children: [
                  Container(width: 11, height: 1, color: AppColors.gold),
                  const SizedBox(width: 6),
                  Text(
                    'GENERATIONAL HEALTH',
                    style: AppTextStyles.montserrat(
                      13,
                      weight: FontWeight.w500,
                      color: AppColors.gold,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(width: 11, height: 1, color: AppColors.gold),
                ],
              ),
            ],
          ],
        ),
      ],
    );
  }
}
