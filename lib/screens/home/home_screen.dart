import 'package:evolion/core/theme/app_colors.dart';
import 'package:evolion/screens/early_access/early_access_screen.dart';
import 'package:evolion/widgets/evolion_app_bar.dart';
import 'package:evolion/widgets/marquee_ticker.dart';
import 'package:evolion/widgets/section_banner.dart';
import 'package:evolion/widgets/sections/app_showcase_section.dart';
import 'package:evolion/widgets/sections/cta_banner_section.dart';
import 'package:evolion/widgets/sections/final_cta_section.dart';
import 'package:evolion/widgets/sections/footer_section.dart';
import 'package:evolion/widgets/sections/hero_section.dart';
import 'package:evolion/widgets/sections/memberships_section.dart';
import 'package:evolion/widgets/sections/peptides_section.dart';
import 'package:evolion/widgets/sections/process_section.dart';
import 'package:evolion/widgets/sections/systems_section.dart';
import 'package:evolion/widgets/sections/trust_section.dart';
import 'package:evolion/widgets/sections/what_we_offer_section.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _isScrolled = false;

  final _homeKey = GlobalKey();
  final _systemsKey = GlobalKey();
  final _offerKey = GlobalKey();
  final _membershipsKey = GlobalKey();
  final _peptidesKey = GlobalKey();
  final _processKey = GlobalKey();
  final _contactKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      final scrolled = _scrollController.offset > 20;
      if (scrolled != _isScrolled) {
        setState(() => _isScrolled = scrolled);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _openEarlyAccess() {
    Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (_) => const EarlyAccessScreen()),
    );
  }

  void _scrollToSection(String section) {
    final key = switch (section) {
      'home' => _homeKey,
      'about' => _offerKey,
      'process' => _processKey,
      'memberships' => _membershipsKey,
      'peptides' => _peptidesKey,
      'contact' => _contactKey,
      'resources' => _offerKey,
      _ => _homeKey,
    };

    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    }
  }

  Widget _section(GlobalKey key, Widget child) {
    return KeyedSubtree(key: key, child: child);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          SliverAppBar(
            pinned: true,
            toolbarHeight: 83,
            backgroundColor: Colors.transparent,
            elevation: 0,
            flexibleSpace: EvolionAppBar(
              isScrolled: _isScrolled,
              onNavigate: _scrollToSection,
              onEarlyAccess: _openEarlyAccess,
            ),
          ),
          SliverToBoxAdapter(
            child: Column(
              children: [
                _section(
                  _homeKey,
                  HeroSection(
                    onEarlyAccess: _openEarlyAccess,
                    onHowItWorks: () => _scrollToSection('process'),
                  ),
                ),
                SectionBanner(
                  backgroundColor: AppColors.goldLight.withValues(alpha: 0.5),
                  text:
                      'So what does "optimized" actually look like for you? Keep scrolling it starts with the systems that move the needle.',
                ),
                _section(_systemsKey, const SystemsSection()),
                SectionBanner(
                  backgroundImage: 'assets/images/banner_dark.png',
                  textSpans: [
                    TextSpan(
                      text: 'Six',
                      style: TextStyle(
                        color: AppColors.goldLight,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const TextSpan(text: ' '),
                    TextSpan(
                      text: 'systems',
                      style: TextStyle(
                        color: AppColors.goldLight,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const TextSpan(
                      text: '. One coordinated plan. Here\'s exactly what we do to optimize each one.',
                    ),
                  ],
                  text: '',
                ),
                _section(_offerKey, const WhatWeOfferSection()),
                CtaBannerSection(onStartToday: _openEarlyAccess),
                const TrustSection(),
                SectionBanner(
                  backgroundImage: 'assets/images/banner_gold.png',
                  fontSize: 16,
                  text:
                      'Early-access founding pricing — reserve your rate now and be first in line when memberships open.',
                ),
                _section(
                  _membershipsKey,
                  MembershipsSection(onSignUp: _openEarlyAccess),
                ),
                _section(
                  _peptidesKey,
                  PeptidesSection(onAddToCart: _openEarlyAccess),
                ),
                SectionBanner(
                  gradient: AppColors.goldBannerGradient,
                  text: 'Wondering how you actually get started? It\'s simpler than you think.',
                ),
                _section(
                  _processKey,
                  ProcessSection(onSignUp: _openEarlyAccess),
                ),
                AppShowcaseSection(onJoinWaitlist: _openEarlyAccess),
                const MarqueeTicker(
                  items: [
                    'The platform launches soon',
                    'The early access list is filling now.',
                  ],
                ),
                FinalCtaSection(onClaimAccess: _openEarlyAccess),
                _section(
                  _contactKey,
                  FooterSection(onNavigate: _scrollToSection),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
