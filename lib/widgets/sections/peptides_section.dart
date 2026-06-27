import 'package:evolion/core/constants/breakpoints.dart';
import 'package:evolion/core/theme/app_colors.dart';
import 'package:evolion/core/theme/app_text_styles.dart';
import 'package:evolion/widgets/evolion_button.dart';
import 'package:evolion/widgets/page_section.dart';
import 'package:flutter/material.dart';

class PeptidesSection extends StatelessWidget {
  const PeptidesSection({super.key, required this.onAddToCart});

  final VoidCallback onAddToCart;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < Breakpoints.tablet;

    return PageSection(
      gradient: AppColors.darkSectionGradient,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 103,
        vertical: isMobile ? 24 : 40,
      ),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: AppColors.peptidesGradient,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.white.withValues(alpha: 0.23), width: 3),
          boxShadow: const [
            BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, 4)),
          ],
        ),
        child: isMobile ? _buildMobile(onAddToCart) : _buildDesktop(onAddToCart),
      ),
    );
  }

  Widget _buildTextBlock() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'PEPTIDES & ADD-ONS',
          style: AppTextStyles.poppins(
            18,
            weight: FontWeight.w700,
            color: AppColors.goldLight,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Ready to go further? Amplify your results with peptides, advanced lab panels, and professional grade supplements added to your plan whenever you are.',
          style: AppTextStyles.montserrat(16, weight: FontWeight.w500),
        ),
      ],
    );
  }

  Widget _buildMobile(VoidCallback onAddToCart) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.add_circle_outline, color: AppColors.goldLight, size: 54),
        const SizedBox(height: 16),
        _buildTextBlock(),
        const SizedBox(height: 16),
        EvolionOutlinedButton(
          label: 'ADD TO CART NOW',
          onPressed: onAddToCart,
          width: double.infinity,
        ),
      ],
    );
  }

  Widget _buildDesktop(VoidCallback onAddToCart) {
    return Row(
      children: [
        const Icon(Icons.add_circle_outline, color: AppColors.goldLight, size: 54),
        const SizedBox(width: 24),
        Expanded(child: _buildTextBlock()),
        const SizedBox(width: 24),
        EvolionOutlinedButton(
          label: 'ADD TO CART NOW',
          onPressed: onAddToCart,
          width: 216,
        ),
      ],
    );
  }
}
