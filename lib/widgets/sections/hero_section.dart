import 'package:evolion/core/constants/asset_paths.dart';
import 'package:evolion/core/constants/breakpoints.dart';
import 'package:evolion/core/theme/app_colors.dart';
import 'package:evolion/core/theme/app_text_styles.dart';
import 'package:evolion/widgets/evolion_button.dart';
import 'package:flutter/material.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({
    super.key,
    required this.onEarlyAccess,
    required this.onHowItWorks,
  });

  final VoidCallback onEarlyAccess;
  final VoidCallback onHowItWorks;

  static const _trustBadges = [
    (Icons.medical_services_outlined, 'PROVIDER', 'GUIDE'),
    (Icons.science_outlined, 'EVIDENCE', 'BASED'),
    (Icons.analytics_outlined, 'DATA', 'DRIVEN'),
    (Icons.show_chart, 'RESULT', 'YOU CAN MEASURE'),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = Breakpoints.isMobile(width);

    return SizedBox(
      width: double.infinity,
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              AssetPaths.heroBg,
              fit: BoxFit.cover,
              alignment: Alignment.topRight,
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    Colors.black.withValues(alpha: 0.85),
                    Colors.black.withValues(alpha: 0.4),
                    Colors.black.withValues(alpha: 0.2),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(
              isMobile ? 20 : 100,
              isMobile ? 100 : 135,
              isMobile ? 20 : 100,
              isMobile ? 40 : 60,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'OPTIMIZE TODAY.',
                  style: AppTextStyles.bebas(isMobile ? 48 : 90),
                ),
                Transform.translate(
                  offset: Offset(isMobile ? 20 : 104, 0),
                  child: Text(
                    'THRIVE FOR YEARS.',
                    style: AppTextStyles.bebas(
                      isMobile ? 48 : 90,
                      color: AppColors.goldLight,
                    ),
                  ),
                ),
                Transform.translate(
                  offset: Offset(isMobile ? 40 : 264, 0),
                  child: Text(
                    'LEAVE A LEGACY.',
                    style: AppTextStyles.poppins(
                      isMobile ? 24 : 40,
                      weight: FontWeight.w500,
                    ).copyWith(
                      shadows: const [
                        Shadow(color: Colors.black, offset: Offset(1, 3), blurRadius: 4),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'STOP SETTLING FOR NORMAL.',
                  style: AppTextStyles.bebas(24, color: AppColors.goldLight),
                ),
                const SizedBox(height: 8),
                ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: isMobile ? double.infinity : 492),
                  child: Text(
                    'EVOLION is a premium, provider-guided health optimization platform helping people improve hormones, performance, recovery, and longevity through the philosophy of Generational Health.',
                    style: AppTextStyles.montserrat(16, weight: FontWeight.w500),
                  ),
                ),
                const SizedBox(height: 32),
                Wrap(
                  spacing: 16,
                  runSpacing: 12,
                  children: [
                    EvolionButton(
                      label: 'GET EARLY ACCESS',
                      onPressed: onEarlyAccess,
                      width: isMobile ? double.infinity : 216,
                    ),
                    EvolionOutlinedButton(
                      label: 'SEE HOW IT WORKS',
                      onPressed: onHowItWorks,
                      width: isMobile ? double.infinity : 216,
                    ),
                  ],
                ),
                SizedBox(height: isMobile ? 32 : 48),
                Wrap(
                  spacing: isMobile ? 24 : 48,
                  runSpacing: 16,
                  children: _trustBadges.map((badge) {
                    return SizedBox(
                      width: isMobile ? 120 : null,
                      child: Column(
                        children: [
                          Icon(badge.$1, color: AppColors.goldLight, size: 28),
                          const SizedBox(height: 8),
                          Text(
                            badge.$2,
                            style: AppTextStyles.poppins(12, weight: FontWeight.w500),
                            textAlign: TextAlign.center,
                          ),
                          Text(
                            badge.$3,
                            style: AppTextStyles.poppins(12, weight: FontWeight.w500),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
