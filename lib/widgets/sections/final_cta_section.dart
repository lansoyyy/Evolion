import 'package:evolion/core/constants/asset_paths.dart';
import 'package:evolion/core/constants/breakpoints.dart';
import 'package:evolion/core/theme/app_colors.dart';
import 'package:evolion/core/theme/app_text_styles.dart';
import 'package:evolion/widgets/evolion_button.dart';
import 'package:evolion/widgets/page_section.dart';
import 'package:flutter/material.dart';

class FinalCtaSection extends StatelessWidget {
  const FinalCtaSection({
    super.key,
    required this.onClaimAccess,
  });

  final VoidCallback onClaimAccess;

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(MediaQuery.sizeOf(context).width);

    return Stack(
      children: [
        PageSection(
          gradient: AppColors.darkSectionGradient,
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 20 : 60,
            vertical: isMobile ? 48 : 80,
          ),
          child: Column(
            children: [
              Text(
                'YOUR HEALTH IS',
                textAlign: TextAlign.center,
                style: AppTextStyles.bebas(isMobile ? 40 : 64),
              ),
              Text(
                'YOUR GREATEST ASSET.',
                textAlign: TextAlign.center,
                style: AppTextStyles.bebas(
                  isMobile ? 40 : 64,
                  color: AppColors.goldLight,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'INVEST IN IT. OPTIMIZE IT. PROTECT IT.',
                textAlign: TextAlign.center,
                style: AppTextStyles.montserrat(
                  18,
                  weight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 32),
              EvolionButton(
                label: 'CLAIM YOUR EARLY ACCESS →',
                onPressed: onClaimAccess,
                width: isMobile ? double.infinity : 257,
              ),
              const SizedBox(height: 12),
              Text(
                '2-minute application. Provider-guided from day one.',
                textAlign: TextAlign.center,
                style: AppTextStyles.montserrat(10, weight: FontWeight.w500),
              ),
            ],
          ),
        ),
        Positioned(
          left: isMobile ? 0 : 152,
          bottom: 0,
          child: IgnorePointer(
            child: Opacity(
              opacity: 0.3,
              child: Image.asset(
                AssetPaths.lionWatermark,
                width: isMobile ? 120 : 205,
                height: isMobile ? 160 : 275,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
