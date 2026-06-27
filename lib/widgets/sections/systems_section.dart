import 'package:evolion/core/constants/breakpoints.dart';
import 'package:evolion/core/theme/app_colors.dart';
import 'package:evolion/core/theme/app_text_styles.dart';
import 'package:evolion/widgets/page_section.dart';
import 'package:flutter/material.dart';

class SystemsSection extends StatelessWidget {
  const SystemsSection({super.key});

  static const _systems = [
    (
      Icons.bolt,
      'HORMONES',
      'Rebalance testosterone, estrogen, and the hormones that quietly run your energy, strength, and drive. Feel like yourself again or better.',
    ),
    (
      Icons.flash_on,
      'ENERGY & PERFORMANCE',
      'Trade afternoon crashes for all-day fuel. Sharper focus, stronger output, and the stamina to show up fully at work, in the gym, and at home.',
    ),
    (
      Icons.bedtime_outlined,
      'SLEEP & RECOVERY',
      'Wake up genuinely restored. Deeper sleep, faster recovery, and the resilience to handle whatever your day throws at you.',
    ),
    (
      Icons.fitness_center,
      'BODY COMPOSITION',
      'Build lean muscle, strip away stubborn fat, and reshape your body the safe, sustainable way with a plan that actually sticks.',
    ),
    (
      Icons.favorite_border,
      'LONGEVITY',
      "Don't just live longer live better, longer. Lower inflammation, protect your long-term health, and invest in the decades ahead.",
    ),
    (
      Icons.insights,
      'DATA & INSIGHTS',
      'Stop guessing. Track your labs, biometrics, and real-time progress in one dashboard — so every decision is backed by your numbers.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = Breakpoints.isMobile(width);
    final crossCount = isMobile ? 1 : (width < Breakpoints.tablet ? 2 : 3);

    return PageSection(
      backgroundColor: AppColors.offWhite,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 60,
        vertical: isMobile ? 40 : 48,
      ),
      child: Column(
        children: [
          Text(
            'YOUR BLUEPRINT FOR A BETTER BODY.',
            textAlign: TextAlign.center,
            style: AppTextStyles.montserrat(
              18,
              weight: FontWeight.w700,
              color: AppColors.gold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'WE OPTIMIZE EVERY SYSTEM THAT ACTUALLY MOVES THE NEEDLE.',
            textAlign: TextAlign.center,
            style: AppTextStyles.inter(
              isMobile ? 20 : 30,
              weight: FontWeight.w600,
              color: AppColors.darkText85,
            ).copyWith(letterSpacing: -1.8),
          ),
          const SizedBox(height: 40),
          LayoutBuilder(
            builder: (context, constraints) {
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossCount,
                  crossAxisSpacing: 0,
                  mainAxisSpacing: 32,
                  childAspectRatio: isMobile ? 1.1 : 0.85,
                ),
                itemCount: _systems.length,
                itemBuilder: (context, index) {
                  final system = _systems[index];
                  final showDivider = !isMobile && index % crossCount != crossCount - 1;

                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _SystemCard(
                          icon: system.$1,
                          title: system.$2,
                          description: system.$3,
                        ),
                      ),
                      if (showDivider)
                        Container(
                          width: 2,
                          height: 148,
                          margin: const EdgeInsets.only(left: 8),
                          color: AppColors.dividerGray,
                        ),
                    ],
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SystemCard extends StatelessWidget {
  const _SystemCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        children: [
          Icon(icon, size: 48, color: AppColors.darkText),
          const SizedBox(height: 16),
          Text(
            title,
            textAlign: TextAlign.center,
            style: AppTextStyles.poppins(
              16,
              weight: FontWeight.w600,
              color: AppColors.darkText,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            description,
            textAlign: TextAlign.center,
            style: AppTextStyles.montserrat(
              11,
              weight: FontWeight.w600,
              color: AppColors.darkText,
            ),
          ),
        ],
      ),
    );
  }
}
