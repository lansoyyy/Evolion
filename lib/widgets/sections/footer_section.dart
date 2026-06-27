import 'package:evolion/core/constants/breakpoints.dart';
import 'package:evolion/core/theme/app_colors.dart';
import 'package:evolion/core/theme/app_text_styles.dart';
import 'package:evolion/widgets/evolion_logo.dart';
import 'package:evolion/widgets/page_section.dart';
import 'package:flutter/material.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({
    super.key,
    required this.onNavigate,
  });

  final void Function(String section) onNavigate;

  static const _links = [
    ('MEMBERSHIPS', 'memberships'),
    ('PEPTIDES', 'peptides'),
    ('HOW IT WORKS', 'process'),
    ('ABOUT', 'about'),
    ('RESOURCES', 'resources'),
    ('CONTACT', 'contact'),
  ];

  static const _legalLinks = [
    'Privacy Policy',
    'Terms of Service',
    'Medical Disclaimer',
    'HIPAA Notice',
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < Breakpoints.tablet;

    return PageSection(
      backgroundColor: AppColors.black,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 84,
        vertical: isMobile ? 32 : 48,
      ),
      child: Column(
        children: [
          if (isMobile) ...[
            const EvolionLogo(compact: true),
            const SizedBox(height: 24),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 16,
              runSpacing: 12,
              children: _links
                  .map(
                    (link) => InkWell(
                      onTap: () => onNavigate(link.$2),
                      child: Text(
                        link.$1,
                        style: AppTextStyles.poppins(16, weight: FontWeight.w500),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ] else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const EvolionLogo(),
                const Spacer(),
                Row(
                  children: _links
                      .map(
                        (link) => Padding(
                          padding: const EdgeInsets.only(left: 24),
                          child: InkWell(
                            onTap: () => onNavigate(link.$2),
                            child: Text(
                              link.$1,
                              style: AppTextStyles.poppins(16, weight: FontWeight.w500),
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          const SizedBox(height: 24),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 16,
            children: [
              Icon(Icons.camera_alt_outlined, color: AppColors.goldLight, size: 24),
              Icon(Icons.facebook, color: AppColors.goldLight, size: 24),
              Icon(Icons.play_circle_outline, color: AppColors.goldLight, size: 24),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            '© 2026 EVOLION. All rights reserved.',
            style: AppTextStyles.montserrat(16, weight: FontWeight.w300),
          ),
          const SizedBox(height: 16),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 24,
            runSpacing: 8,
            children: _legalLinks
                .map(
                  (link) => Text(
                    link,
                    style: AppTextStyles.montserrat(16, weight: FontWeight.w300),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
