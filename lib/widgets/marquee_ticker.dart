import 'package:evolion/core/theme/app_colors.dart';
import 'package:evolion/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class MarqueeTicker extends StatefulWidget {
  const MarqueeTicker({
    super.key,
    required this.items,
    this.backgroundColor = AppColors.tickerBrown,
    this.height = 63,
  });

  final List<String> items;
  final Color backgroundColor;
  final double height;

  @override
  State<MarqueeTicker> createState() => _MarqueeTickerState();
}

class _MarqueeTickerState extends State<MarqueeTicker>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 25),
    )..addListener(() {
        if (_scrollController.hasClients) {
          final maxScroll = _scrollController.position.maxScrollExtent;
          _scrollController.jumpTo(_controller.value * maxScroll);
        }
      })
      ..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: widget.backgroundColor,
      child: SizedBox(
        height: widget.height,
        child: ListView(
          controller: _scrollController,
          scrollDirection: Axis.horizontal,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            for (var i = 0; i < 3; i++) ..._buildItems(),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildItems() {
    return widget.items.expand((text) sync* {
      yield Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 7,
              height: 7,
              decoration: const BoxDecoration(
                color: AppColors.goldLight,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 16),
            Text(
              text,
              style: AppTextStyles.inter(24, weight: FontWeight.w500),
            ),
          ],
        ),
      );
    }).toList();
  }
}
