import 'package:evolion/core/constants/breakpoints.dart';
import 'package:evolion/core/theme/app_colors.dart';
import 'package:evolion/core/theme/app_text_styles.dart';
import 'package:evolion/widgets/evolion_button.dart';
import 'package:evolion/widgets/evolion_logo.dart';
import 'package:flutter/material.dart';

class EvolionAppBar extends StatelessWidget {
  const EvolionAppBar({
    super.key,
    required this.onNavigate,
    required this.onEarlyAccess,
    this.isScrolled = false,
  });

  final void Function(String section) onNavigate;
  final VoidCallback onEarlyAccess;
  final bool isScrolled;

  static const _navItems = [
    ('HOME', 'home'),
    ('ABOUT', 'about'),
    ('HOW IT WORKS', 'process'),
    ('MEMBERSHIPS', 'memberships'),
    ('CONTACT', 'contact'),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < Breakpoints.tablet;

    return Container(
      height: 83,
      decoration: BoxDecoration(
        color: AppColors.navOverlay,
        boxShadow: isScrolled
            ? [BoxShadow(color: Colors.black.withValues(alpha: 0.3), blurRadius: 8)]
            : null,
      ),
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 24),
      child: Row(
        children: [
          EvolionLogo(compact: isMobile),
          const Spacer(),
          if (!isMobile) ...[
            ..._navItems.map(
              (item) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: InkWell(
                  onTap: () => onNavigate(item.$2),
                  child: Text(
                    item.$1,
                    style: AppTextStyles.poppins(16, weight: FontWeight.w500),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            EvolionButton(
              label: 'GET EARLY ACCESS',
              onPressed: onEarlyAccess,
              width: 192,
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ] else
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.menu, color: AppColors.white),
                  onPressed: () => _showMobileMenu(context),
                ),
              ],
            ),
        ],
      ),
    );
  }

  void _showMobileMenu(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.black,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final item in _navItems)
                  ListTile(
                    title: Text(
                      item.$1,
                      style: AppTextStyles.poppins(16),
                    ),
                    onTap: () {
                      Navigator.pop(context);
                      onNavigate(item.$2);
                    },
                  ),
                const SizedBox(height: 16),
                EvolionButton(
                  label: 'GET EARLY ACCESS',
                  onPressed: () {
                    Navigator.pop(context);
                    onEarlyAccess();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
