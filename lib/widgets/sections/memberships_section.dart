import 'package:evolion/core/constants/asset_paths.dart';
import 'package:evolion/core/constants/breakpoints.dart';
import 'package:evolion/core/theme/app_colors.dart';
import 'package:evolion/core/theme/app_text_styles.dart';
import 'package:evolion/widgets/evolion_button.dart';
import 'package:evolion/widgets/page_section.dart';
import 'package:flutter/material.dart';

class MembershipsSection extends StatelessWidget {
  const MembershipsSection({
    super.key,
    required this.onSignUp,
  });

  final VoidCallback onSignUp;

  static const _benefits = [
    'Dedicated provider oversight',
    'Prescription management',
    'Ongoing lab monitoring & analysis',
    'A treatment plan built around your biology',
    'Continuous support & adjustments',
    'Early access to the EVOLION app',
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < Breakpoints.tablet;

    return PageSection(
      gradient: AppColors.darkSectionGradient,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 101,
        vertical: isMobile ? 48 : 80,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'TAILORED OPTIMIZATION.',
            style: AppTextStyles.inter(
              20,
              weight: FontWeight.w600,
              color: AppColors.goldLight,
            ),
          ),
          Text(
            'MEMBERSHIPS',
            style: AppTextStyles.bebas(isMobile ? 48 : 64),
          ),
          Text(
            'DESIGNED FOR YOU.',
            style: AppTextStyles.bebas(
              isMobile ? 48 : 64,
              color: AppColors.goldLight,
            ),
          ),
          const SizedBox(height: 16),
          if (!isMobile)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Spacer(flex: 1),
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'One membership.',
                        style: AppTextStyles.inter(
                          20,
                          weight: FontWeight.w700,
                          color: AppColors.goldLight,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'A full team of experts, a custom protocol, and ongoing optimization — for less than most people spend on coffee and takeout each month.',
                        style: AppTextStyles.montserrat(18, weight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
              ],
            )
          else
            Text(
              'A full team of experts, a custom protocol, and ongoing optimization — for less than most people spend on coffee and takeout each month.',
              style: AppTextStyles.montserrat(16, weight: FontWeight.w500),
            ),
          const SizedBox(height: 40),
          if (isMobile) ...[
            _MembershipCard(
              title: 'MALE HORMONE\nOPTIMIZATION',
              description:
                  "Reclaim your edge. Optimize testosterone, boost energy, build lean muscle, reignite your drive, and perform at the level you've been missing.",
              imagePath: AssetPaths.membershipMale,
              gradient: AppColors.membershipDarkGradient,
              benefits: _benefits,
              onSignUp: onSignUp,
            ),
            const SizedBox(height: 24),
            _MembershipCard(
              title: 'FEMALE HORMONE\nOPTIMIZATION',
              description:
                  'Feel like you again. Balance your hormones, lift your mood, restore your energy, support your metabolism, and elevate how you feel every single day.',
              imagePath: AssetPaths.membershipFemale,
              gradient: AppColors.membershipPurpleGradient,
              benefits: _benefits,
              onSignUp: onSignUp,
              mirrorImage: true,
            ),
          ] else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _MembershipCard(
                    title: 'MALE HORMONE\nOPTIMIZATION',
                    description:
                        "Reclaim your edge. Optimize testosterone, boost energy, build lean muscle, reignite your drive, and perform at the level you've been missing.",
                    imagePath: AssetPaths.membershipMale,
                    gradient: AppColors.membershipDarkGradient,
                    benefits: _benefits,
                    onSignUp: onSignUp,
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: _MembershipCard(
                    title: 'FEMALE HORMONE\nOPTIMIZATION',
                    description:
                        'Feel like you again. Balance your hormones, lift your mood, restore your energy, support your metabolism, and elevate how you feel every single day.',
                    imagePath: AssetPaths.membershipFemale,
                    gradient: AppColors.membershipPurpleGradient,
                    benefits: _benefits,
                    onSignUp: onSignUp,
                    mirrorImage: true,
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _MembershipCard extends StatelessWidget {
  const _MembershipCard({
    required this.title,
    required this.description,
    required this.imagePath,
    required this.gradient,
    required this.benefits,
    required this.onSignUp,
    this.mirrorImage = false,
  });

  final String title;
  final String description;
  final String imagePath;
  final Gradient gradient;
  final List<String> benefits;
  final VoidCallback onSignUp;
  final bool mirrorImage;

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(MediaQuery.sizeOf(context).width);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        gradient: gradient,
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(
            right: 0,
            top: 0,
            bottom: 74,
            width: isMobile ? 140 : 200,
            child: Transform(
              alignment: Alignment.center,
              transform: mirrorImage
                  ? (Matrix4.identity()..scale(-1.0, 1.0))
                  : Matrix4.identity(),
              child: Image.asset(
                imagePath,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.inter(28, weight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                Container(width: 226, height: 2, color: AppColors.goldLight),
                const SizedBox(height: 16),
                ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: isMobile ? double.infinity : 310),
                  child: Text(
                    description,
                    style: AppTextStyles.montserrat(16),
                  ),
                ),
                const SizedBox(height: 16),
                ...benefits.map(
                  (benefit) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.check, color: AppColors.goldLight, size: 16),
                        const SizedBox(width: 8),
                        Expanded(
                          child: benefit.contains('EVOLION')
                              ? RichText(
                                  text: TextSpan(
                                    style: AppTextStyles.montserrat(
                                      14,
                                      weight: FontWeight.w500,
                                    ),
                                    children: const [
                                      TextSpan(text: 'Early access to the '),
                                      TextSpan(
                                        text: 'EVOLION',
                                        style: TextStyle(color: AppColors.goldLight),
                                      ),
                                      TextSpan(text: ' app'),
                                    ],
                                  ),
                                )
                              : Text(
                                  benefit,
                                  style: AppTextStyles.montserrat(
                                    14,
                                    weight: FontWeight.w500,
                                  ),
                                ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              height: 74,
              color: AppColors.darkText.withValues(alpha: 0.5),
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  Text(
                    'STARTER PLAN',
                    style: AppTextStyles.bebas(36, color: AppColors.goldLight),
                  ),
                  const Spacer(),
                  EvolionButton(
                    label: 'SIGN UP HERE',
                    onPressed: onSignUp,
                    width: isMobile ? 140 : 216,
                    fontSize: 16,
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
