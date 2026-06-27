import 'package:evolion/core/constants/breakpoints.dart';
import 'package:evolion/core/theme/app_colors.dart';
import 'package:evolion/core/theme/app_text_styles.dart';
import 'package:evolion/widgets/evolion_button.dart';
import 'package:evolion/widgets/page_section.dart';
import 'package:flutter/material.dart';

class CtaBannerSection extends StatelessWidget {
  const CtaBannerSection({
    super.key,
    required this.onStartToday,
  });

  final VoidCallback onStartToday;

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(MediaQuery.sizeOf(context).width);

    return PageSection(
      backgroundColor: AppColors.offWhite,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 101,
        vertical: isMobile ? 32 : 48,
      ),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'This is what your future protocol is built from. Early access members will be the first to unlock it and the first to lock in founding member pricing before launch.',
                  style: AppTextStyles.inter(
                    18,
                    weight: FontWeight.w500,
                    color: AppColors.darkText,
                  ),
                ),
                const SizedBox(height: 24),
                EvolionButton(
                  label: 'START TODAY',
                  onPressed: onStartToday,
                  fontSize: 18,
                ),
              ],
            )
          : Row(
              children: [
                Expanded(
                  child: Text(
                    'This is what your future protocol is built from. Early access members will be the first to unlock it and the first to lock in founding member pricing before launch.',
                    style: AppTextStyles.inter(
                      24,
                      weight: FontWeight.w500,
                      color: AppColors.darkText,
                    ),
                  ),
                ),
                const SizedBox(width: 24),
                EvolionButton(
                  label: 'START TODAY',
                  onPressed: onStartToday,
                  width: 216,
                  fontSize: 18,
                ),
              ],
            ),
    );
  }
}
