import 'package:evolion/core/constants/breakpoints.dart';
import 'package:evolion/core/theme/app_colors.dart';
import 'package:evolion/core/theme/app_text_styles.dart';
import 'package:evolion/widgets/page_section.dart';
import 'package:flutter/material.dart';

class TrustSection extends StatelessWidget {
  const TrustSection({super.key});

  static const _items = [
    (Icons.medical_information_outlined, 'PROVIDER\nGUIDED CARE'),
    (Icons.biotech_outlined, 'EVIDENCE BASED\nPROTOCOLS'),
    (Icons.lock_outline, 'HIPAA\nCOMPLIANT'),
    (Icons.shield_outlined, 'SECURE &\nPRIVATE'),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = Breakpoints.isMobile(width);

    return PageSection(
      backgroundColor: AppColors.offWhiteAlt,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 60,
        vertical: isMobile ? 32 : 48,
      ),
      child: Column(
        children: [
          Text(
            'ROOTED IN SCIENCE.',
            style: AppTextStyles.montserrat(
              18,
              weight: FontWeight.w700,
              color: AppColors.gold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'FOCUSED ON YOU.',
            style: AppTextStyles.inter(
              isMobile ? 22 : 30,
              weight: FontWeight.w600,
              color: AppColors.darkText85,
            ).copyWith(letterSpacing: -1.8),
          ),
          const SizedBox(height: 32),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: isMobile ? 24 : 48,
            runSpacing: 24,
            children: _items.map((item) {
              return SizedBox(
                width: isMobile ? 140 : 160,
                child: Column(
                  children: [
                    Icon(item.$1, size: 48, color: AppColors.gold),
                    const SizedBox(height: 12),
                    Text(
                      item.$2,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.poppins(
                        14,
                        weight: FontWeight.w600,
                        color: AppColors.darkText,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
