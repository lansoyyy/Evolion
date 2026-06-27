import 'package:evolion/core/constants/asset_paths.dart';
import 'package:evolion/core/constants/breakpoints.dart';
import 'package:evolion/core/theme/app_colors.dart';
import 'package:evolion/core/theme/app_text_styles.dart';
import 'package:evolion/widgets/evolion_button.dart';
import 'package:evolion/widgets/page_section.dart';
import 'package:flutter/material.dart';

class ProcessSection extends StatelessWidget {
  const ProcessSection({
    super.key,
    required this.onSignUp,
  });

  final VoidCallback onSignUp;

  static const _steps = [
    (
      'APPLY',
      'No endless waiting rooms. No one-size-fits-all advice. Just a clear path built around your biology.',
    ),
    (
      'LABS',
      "We dig into your labs and key health markers to see exactly what's happening beneath the surface.",
    ),
    (
      'PROVIDER REVIEW',
      'A real provider reviews your results no algorithms playing doctor and maps out your strategy.',
    ),
    (
      'YOUR PERSONALIZED PLAN',
      'Get a custom protocol built around your body, your goals, and your life. Nothing generic. Nothing wasted.',
    ),
    (
      'TRACK & OPTIMIZE',
      'We monitor your progress, fine-tune your plan, and keep raising your baseline because optimization never stops.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = Breakpoints.isMobile(width);

    return PageSection(
      backgroundColor: AppColors.offWhite,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 60,
        vertical: isMobile ? 40 : 60,
      ),
      child: Column(
        children: [
          Text(
            'A SIMPLE, PROVEN PROCESS.',
            style: AppTextStyles.montserrat(
              18,
              weight: FontWeight.w700,
              color: AppColors.gold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'FROM CURIOUS TO OPTIMIZED IN FIVE STEPS.',
            textAlign: TextAlign.center,
            style: AppTextStyles.inter(
              isMobile ? 20 : 30,
              weight: FontWeight.w600,
              color: AppColors.darkText85,
            ).copyWith(letterSpacing: -1.8),
          ),
          const SizedBox(height: 16),
          Text(
            'No endless waiting rooms. No one-size-fits-all advice. Just a clear path built around your biology.',
            textAlign: TextAlign.center,
            style: AppTextStyles.montserrat(
              16,
              weight: FontWeight.w600,
              color: AppColors.darkText,
            ),
          ),
          const SizedBox(height: 32),
          if (!isMobile)
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                AssetPaths.processTimeline,
                width: double.infinity,
                height: 102,
                fit: BoxFit.cover,
              ),
            ),
          const SizedBox(height: 32),
          if (isMobile)
            Column(
              children: _steps.map((step) => _StepCard(title: step.$1, description: step.$2)).toList(),
            )
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: _steps
                  .map(
                    (step) => Expanded(
                      child: _StepCard(title: step.$1, description: step.$2),
                    ),
                  )
                  .toList(),
            ),
          const SizedBox(height: 40),
          EvolionButton(
            label: 'SIGN UP NOW',
            onPressed: onSignUp,
            width: 216,
            fontSize: 18,
          ),
        ],
      ),
    );
  }
}

class _StepCard extends StatelessWidget {
  const _StepCard({required this.title, required this.description});

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      child: Column(
        children: [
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
