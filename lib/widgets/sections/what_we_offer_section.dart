import 'package:evolion/core/constants/asset_paths.dart';
import 'package:evolion/core/constants/breakpoints.dart';
import 'package:evolion/core/theme/app_colors.dart';
import 'package:evolion/core/theme/app_text_styles.dart';
import 'package:evolion/widgets/page_section.dart';
import 'package:flutter/material.dart';

class WhatWeOfferSection extends StatelessWidget {
  const WhatWeOfferSection({super.key});

  static const _leftServices = [
    (
      AssetPaths.icon1A,
      'HORMONE\nOPTIMIZATION',
      'Dial in the hormones that drive your energy, mood, muscle, metabolism, and libido — and feel the difference in weeks, not years.',
    ),
    (
      AssetPaths.icon1B,
      'ADVANCED\nLAB TESTING',
      "Deep blood panels and biomarker analysis that reveal what's really happening beneath the surface the data your annual checkup never catches.",
    ),
    (
      AssetPaths.icon1C,
      'PERSONALIZED\nPROTOCOLS',
      'Data-driven plans engineered around your unique biology, goals, and lifestyle. No templates. No guesswork.',
    ),
    (
      AssetPaths.icon1D,
      'PEPTIDES &\nREGENERATIVE\nCARE',
      'Cutting-edge peptides and therapies that accelerate healing, recovery, and cellular regeneration — so your body repairs like it used to.',
    ),
  ];

  static const _rightServices = [
    (
      AssetPaths.icon1E,
      'PERFORMANCE\nOPTIMIZATION',
      "Build real strength, endurance, and a leaner physique. Perform at the level you know you're capable of.",
    ),
    (
      AssetPaths.icon1F,
      'COGNITIVE &\nMENTAL WELLNESS',
      "Sharper focus, clearer thinking, steadier mood. Protect the one asset you can't replace — your mind.",
    ),
    (
      AssetPaths.icon1G,
      'RECOVERY &\nLONGEVITY',
      'Better sleep, lower inflammation, and healthy aging from the inside out. Add life to your years, not just years to your life.',
    ),
    (
      AssetPaths.icon1H,
      'NUTRITION &\nLIFESTYLE',
      'Expert guidance on the food, supplements, and daily habits that turn short-term wins into lifelong results.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = Breakpoints.isMobile(width);

    return Stack(
      children: [
        PageSection(
          gradient: AppColors.darkSectionGradient,
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 20 : 60,
            vertical: isMobile ? 48 : 80,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (isMobile) ...[
                Text(
                  'WHAT WE OFFER',
                  style: AppTextStyles.bebas(48, color: AppColors.goldLight),
                ),
                Container(width: 29, height: 4, color: AppColors.goldLight),
                const SizedBox(height: 24),
              ],
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!isMobile)
                    RotatedBox(
                      quarterTurns: 3,
                      child: Column(
                        children: [
                          Text(
                            'WHAT WE OFFER',
                            style: AppTextStyles.bebas(64, color: AppColors.goldLight),
                          ),
                          const SizedBox(height: 8),
                          Container(width: 29, height: 4, color: AppColors.goldLight),
                        ],
                      ),
                    ),
                  if (!isMobile) const SizedBox(width: 40),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'COMPREHENSIVE CARE.',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.bebas(isMobile ? 40 : 64),
                        ),
                        Text(
                          'PERSONALIZED FOR YOU.',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.bebas(
                            isMobile ? 40 : 64,
                            color: AppColors.goldLight,
                          ),
                        ),
                        Container(
                          width: 29,
                          height: 4,
                          margin: const EdgeInsets.only(top: 8),
                          color: AppColors.goldLight,
                        ),
                        const SizedBox(height: 16),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 448),
                          child: Text(
                            'Advanced science meets a protocol built for one person — you. The result: more energy, faster recovery, and a longer, stronger life.',
                            textAlign: TextAlign.center,
                            style: AppTextStyles.montserrat(
                              18,
                              weight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 48),
              if (isMobile) ...[
                ..._leftServices.map((s) => _ServiceRow(service: s)),
                const SizedBox(height: 24),
                ..._rightServices.map((s) => _ServiceRow(service: s)),
              ] else
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        children: _leftServices.map((s) => _ServiceRow(service: s)).toList(),
                      ),
                    ),
                    Container(width: 1, height: 454, color: AppColors.gold),
                    Expanded(
                      child: Column(
                        children: _rightServices.map((s) => _ServiceRow(service: s)).toList(),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
        Positioned(
          left: isMobile ? 20 : 124,
          top: isMobile ? 20 : 0,
          bottom: 0,
          child: IgnorePointer(
            child: Opacity(
              opacity: 0.15,
              child: Image.asset(
                AssetPaths.lionWatermark,
                fit: BoxFit.contain,
                width: isMobile ? 200 : 557,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ServiceRow extends StatelessWidget {
  const _ServiceRow({required this.service});

  final (String, String, String) service;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(service.$1, width: 80, height: 68, fit: BoxFit.contain),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  service.$2,
                  style: AppTextStyles.montserrat(
                    18,
                    weight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  service.$3,
                  style: AppTextStyles.montserrat(
                    14,
                    weight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
