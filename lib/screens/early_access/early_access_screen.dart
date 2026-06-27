import 'package:evolion/core/theme/app_colors.dart';
import 'package:evolion/core/theme/app_text_styles.dart';
import 'package:evolion/widgets/evolion_button.dart';
import 'package:flutter/material.dart';

class EarlyAccessScreen extends StatelessWidget {
  const EarlyAccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        backgroundColor: AppColors.navOverlay,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Early Access',
          style: AppTextStyles.poppins(18, weight: FontWeight.w600),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'GET EARLY ACCESS',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bebas(48, color: AppColors.goldLight),
                ),
                const SizedBox(height: 16),
                Text(
                  'Join the founding member list and be first in line when EVOLION launches.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.montserrat(16, weight: FontWeight.w500),
                ),
                const SizedBox(height: 32),
                TextField(
                  style: AppTextStyles.montserrat(16, color: AppColors.white),
                  decoration: InputDecoration(
                    labelText: 'Email',
                    labelStyle: AppTextStyles.montserrat(14, color: AppColors.goldLight),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: AppColors.gold.withValues(alpha: 0.5)),
                      borderRadius: BorderRadius.circular(3),
                    ),
                    focusedBorder: const OutlineInputBorder(
                      borderSide: BorderSide(color: AppColors.gold),
                      borderRadius: BorderRadius.all(Radius.circular(3)),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  style: AppTextStyles.montserrat(16, color: AppColors.white),
                  decoration: InputDecoration(
                    labelText: 'Full Name',
                    labelStyle: AppTextStyles.montserrat(14, color: AppColors.goldLight),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: AppColors.gold.withValues(alpha: 0.5)),
                      borderRadius: BorderRadius.circular(3),
                    ),
                    focusedBorder: const OutlineInputBorder(
                      borderSide: BorderSide(color: AppColors.gold),
                      borderRadius: BorderRadius.all(Radius.circular(3)),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                EvolionButton(
                  label: 'SUBMIT APPLICATION',
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Thank you! You are on the early access list.',
                          style: AppTextStyles.montserrat(14),
                        ),
                        backgroundColor: AppColors.gold,
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),
                Text(
                  '2-minute application. Provider-guided from day one.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.montserrat(10, weight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
