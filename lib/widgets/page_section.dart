import 'package:evolion/core/constants/breakpoints.dart';
import 'package:flutter/material.dart';

class PageSection extends StatelessWidget {
  const PageSection({
    super.key,
    required this.child,
    this.backgroundColor,
    this.gradient,
    this.padding,
    this.maxWidth = Breakpoints.maxContentWidth,
  });

  final Widget child;
  final Color? backgroundColor;
  final Gradient? gradient;
  final EdgeInsets? padding;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = Breakpoints.isMobile(width);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: backgroundColor,
        gradient: gradient,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: Padding(
            padding: padding ??
                EdgeInsets.symmetric(
                  horizontal: isMobile ? 20 : 100,
                  vertical: isMobile ? 40 : 60,
                ),
            child: child,
          ),
        ),
      ),
    );
  }
}
