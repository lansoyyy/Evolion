import 'package:evolion/core/constants/asset_paths.dart';
import 'package:evolion/core/constants/breakpoints.dart';
import 'package:evolion/core/theme/app_colors.dart';
import 'package:evolion/core/theme/app_text_styles.dart';
import 'package:evolion/widgets/evolion_button.dart';
import 'package:evolion/widgets/page_section.dart';
import 'package:flutter/material.dart';

class AppShowcaseSection extends StatelessWidget {
  const AppShowcaseSection({
    super.key,
    required this.onJoinWaitlist,
  });

  final VoidCallback onJoinWaitlist;

  static const _features = [
    'Track your labs, vitals, and progress in real time',
    'Manage prescriptions and dosages with zero guesswork',
    'Log workouts, nutrition, and daily steps',
    'Monitor sleep, HRV, and recovery night after night',
    'Stay connected with your care team — anytime',
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < Breakpoints.tablet;
    final isCompact = width < Breakpoints.desktop;

    return Stack(
      children: [
        PageSection(
          gradient: AppColors.darkSectionGradient,
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 20 : 90,
            vertical: isMobile ? 48 : 80,
          ),
          child: Flex(
            direction: isCompact ? Axis.vertical : Axis.horizontal,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                flex: isCompact ? 0 : 1,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    if (!isCompact)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(30),
                        child: Image.asset(
                          AssetPaths.processTimeline,
                          width: 469,
                          height: 347,
                          fit: BoxFit.cover,
                          opacity: const AlwaysStoppedAnimation(0.3),
                        ),
                      ),
                    Image.asset(
                      AssetPaths.phoneMockup,
                      width: isMobile ? 220 : (width < Breakpoints.desktop ? 260 : 314),
                      fit: BoxFit.contain,
                    ),
                  ],
                ),
              ),
              SizedBox(width: isCompact ? 0 : 48, height: isCompact ? 32 : 0),
              Expanded(
                flex: isCompact ? 0 : 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ALL IN ONE APP.',
                      style: AppTextStyles.bebas(
                        isMobile ? 40 : 64,
                        color: AppColors.goldLight,
                      ),
                    ),
                    Text(
                      'EVERYTHING YOU NEED LAUNCHING SOON.',
                      style: AppTextStyles.montserrat(
                        18,
                        weight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),
                    RichText(
                      text: TextSpan(
                        style: AppTextStyles.montserrat(16, weight: FontWeight.w500),
                        children: const [
                          TextSpan(text: 'The '),
                          TextSpan(
                            text: 'EVOLION',
                            style: TextStyle(color: AppColors.goldLight),
                          ),
                          TextSpan(
                            text:
                                " app is on the way and it'll be your health command center. Labs, prescriptions, dosages, workouts, nutrition, sleep, recovery, and bio-metrics, all tracked in one place. When it launches, your entire optimization will live right in your pocket.",
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Once it launches, the EVOLION app will let you:',
                      style: AppTextStyles.montserrat(
                        18,
                        weight: FontWeight.w600,
                        color: AppColors.goldLight,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ..._features.map(
                      (feature) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.check_circle, color: AppColors.goldLight, size: 17),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                feature,
                                style: AppTextStyles.montserrat(16, weight: FontWeight.w500),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    if (!isCompact) ...[
                      Row(
                        children: [
                          Container(width: 14, height: 2, color: AppColors.goldLight),
                          const SizedBox(width: 12),
                          Text(
                            'Launching soon. Be first in line.',
                            style: AppTextStyles.montserrat(
                              18,
                              weight: FontWeight.w700,
                              color: AppColors.goldLight,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Container(width: 14, height: 2, color: AppColors.goldLight),
                        ],
                      ),
                      const SizedBox(height: 8),
                      RichText(
                        text: TextSpan(
                          style: AppTextStyles.montserrat(
                            14,
                            weight: FontWeight.w500,
                            style: FontStyle.italic,
                          ),
                          children: [
                            const TextSpan(text: 'Join '),
                            TextSpan(
                              text: 'EVOLION',
                              style: AppTextStyles.montserrat(
                                14,
                                weight: FontWeight.w700,
                                style: FontStyle.italic,
                                color: AppColors.goldLight,
                              ),
                            ),
                            const TextSpan(
                              text: ' today and get early access the moment the app goes live!',
                            ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 24),
                    EvolionOutlinedButton(
                      label: 'JOIN THE EARLY-ACCESS LIST →',
                      onPressed: onJoinWaitlist,
                      borderColor: AppColors.goldLight,
                      width: isMobile ? double.infinity : 279,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (!isMobile)
          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            child: IgnorePointer(
              child: Opacity(
                opacity: 0.15,
                child: Image.asset(
                  AssetPaths.lionWatermark,
                  fit: BoxFit.cover,
                  width: 493,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
