
import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/navbar.dart';
import '../widgets/process_section.dart';
import '../widgets/brand_section.dart';
import '../widgets/industry_section.dart';
import '../widgets/waiting_section.dart';
import '../widgets/footer.dart';
import '../pages/portfolio_page.dart';
import '../pages/services_page.dart';
import '../pages/community_values_page.dart';
import '../pages/career_page.dart';
import '../pages/blog_page.dart';
import '../pages/contact_page.dart';

const Color brandOrange = Color(0xFFD97745);

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SelectionArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              NavBar(
                onNavigate: (page) {
                  _handleNavigation(context, page);
                },
              ),
              const HeroSection(),
              const ServicesSection(),
              const AboutSection(),
              const ProcessSection(),
              const BrandSection(),
              const IndustrySection(),
              const WaitingSection(),
              const FooterSection(),
            ],
          ),
        ),
      ),
    );
  }

  void _handleNavigation(BuildContext context, String page) {
    switch (page) {
      case 'Home':
        break;

      case 'WHO WE ARE':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const WhoWeArePage(),
          ),
        );
        break;

      case 'WHAT WE DO':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => WhatWeDoPage(),
          ),
        );
        break;

      case 'Community & Values':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CommunityPage(),
          ),
        );
        break;

      case 'Career':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const CareerPage(),
          ),
        );
        break;

      case 'Blog':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const BlogPage(),
          ),
        );
        break;

      case 'LET’S TALK':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const LetsTalkPage(),
          ),
        );
        break;

      default:
        break;
    }
  }
}

// =====================================================
// HERO SECTION - AUTOMATIC SLIDING BACKGROUND
// =====================================================

class HeroSection extends StatefulWidget {
  const HeroSection({super.key});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection> {
  final PageController _pageController = PageController();

  Timer? _slideTimer;

  int _currentPage = 0;

  final List<String> heroImages = [
    'assets/images/mind2.jpg',
    'assets/images/hero1.jpg',
    'assets/images/hero2.jpg',
  ];

  @override
  void initState() {
    super.initState();

    _slideTimer = Timer.periodic(
      const Duration(seconds: 5),
      (timer) {
        if (!_pageController.hasClients) return;

        final nextPage =
            (_pageController.page?.round() ?? _currentPage) + 1;

        _currentPage = nextPage;

        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 1000),
          curve: Curves.easeInOutCubic,
        );
      },
    );
  }

  @override
  void dispose() {
    _slideTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, pageConstraints) {
        final mobile = pageConstraints.maxWidth < 750;

        final content = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'DIGITAL SOLUTIONS  •  INNOVATION  •  TECHNOLOGY',
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w800,
                letterSpacing: 2,
              ),
            ),

            const SizedBox(height: 24),

            Text(
              'Empower your business with digital innovation.',
              style: TextStyle(
                fontSize: mobile ? 40 : 62,
                height: 1.12,
                fontWeight: FontWeight.w900,
                color: Colors.white,
                letterSpacing: -1.8,
              ),
            ),

            const SizedBox(height: 22),

            const Text(
              'We create digital products, develop powerful '
              'software, and deliver technology solutions '
              'that help businesses move forward.',
              style: TextStyle(
                fontSize: 16,
                height: 1.8,
                color: Colors.white,
                fontWeight: FontWeight.w400,
              ),
            ),

            const SizedBox(height: 32),

            Wrap(
              spacing: 14,
              runSpacing: 14,
              children: [
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: brandOrange,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 20,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'LET’S TALK',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1,
                    ),
                  ),
                ),

                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(
                      color: brandOrange,
                      width: 1.5,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 20,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  child: const Text(
                    'EXPLORE SERVICES',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ],
        );

        return Container(
          width: double.infinity,
          constraints: BoxConstraints(
            minHeight: mobile ? 680 : 720,
          ),
          child: Stack(
            fit: StackFit.loose,
            children: [
              Positioned.fill(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: null,
                  onPageChanged: (index) {
                    _currentPage = index;
                  },
                  itemBuilder: (context, index) {
                    final imageIndex = index % heroImages.length;

                    return Image.asset(
                      heroImages[imageIndex],
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                      alignment: Alignment.center,
                      filterQuality: FilterQuality.high,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: const Color(0xFF101C36),
                          child: const Center(
                            child: Icon(
                              Icons.image_not_supported_outlined,
                              color: Colors.white54,
                              size: 45,
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),

              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.30),
                  ),
                ),
              ),

              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [
                        Colors.black.withOpacity(0.42),
                        Colors.black.withOpacity(0.12),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),

              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: 1250,
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: mobile ? 24 : 45,
                      vertical: mobile ? 85 : 110,
                    ),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: SizedBox(
                        width: mobile ? double.infinity : 720,
                        child: content,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// =====================================================
// SERVICES SECTION
// =====================================================

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  static const List<ServiceData> services = [
    ServiceData(
      title: 'Web Development',
      description:
          'Custom responsive websites designed around your business goals.',
      number: '01',
      icon: Icons.web_rounded,
      imagePath: 'assets/images/web.jpg',
      accent: Color(0xFF536FE0),
      features: [
        'Responsive Websites',
        'E-commerce',
        'Web Applications',
      ],
    ),
    ServiceData(
      title: 'Mobile App Development',
      description:
          'Powerful applications for engaging mobile experiences.',
      number: '02',
      icon: Icons.phone_iphone_rounded,
      imagePath: 'assets/images/mobile.jpg',
      accent: Color(0xFF319879),
      features: [
        'Android Apps',
        'iOS Apps',
        'App Integration',
      ],
    ),
    ServiceData(
      title: 'Graphic Design & UI/UX',
      description:
          'Creative visual identities and intuitive user experiences.',
      number: '03',
      icon: Icons.palette_outlined,
      imagePath: 'assets/images/graphics.jpg',
      accent: Color(0xFF9463CE),
      features: [
        'Brand Identity',
        'UI Design',
        'User Experience',
      ],
    ),
    ServiceData(
      title: 'Game Development',
      description:
          'Interactive games and immersive digital experiences.',
      number: '04',
      icon: Icons.sports_esports_rounded,
      imagePath: 'assets/images/service-game-photo.png',
      accent: Color(0xFFE58B55),
    ),
    ServiceData(
      title: 'Cloud & Hybrid Solutions',
      description:
          'Scalable cloud solutions for modern business infrastructure.',
      number: '05',
      icon: Icons.cloud_outlined,
      imagePath: 'assets/images/service-cloud-photo.png',
      accent: Color(0xFF438DCB),
    ),
    ServiceData(
      title: 'On-Premise IT Solutions',
      description:
          'Reliable IT infrastructure and technology management.',
      number: '06',
      icon: Icons.dns_outlined,
      imagePath: 'assets/images/service-it-photo.jpg',
      accent: Color(0xFFC58A2B),
      features: [
        'Network Setup',
        'Server Management',
        'IT Support',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFFF4F6FA),
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 85,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 30,
                    height: 3,
                    decoration: BoxDecoration(
                      color: brandOrange,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'WHAT WE DO',
                    style: TextStyle(
                      color: brandOrange,
                      fontWeight: FontWeight.w900,
                      fontSize: 12,
                      letterSpacing: 2.5,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              LayoutBuilder(
                builder: (context, constraints) {
                  final mobile = constraints.maxWidth < 600;

                  return RichText(
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: mobile ? 32 : 42,
                        height: 1.2,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -1.3,
                        color: const Color(0xFF101C36),
                      ),
                      children: const [
                        TextSpan(text: 'Ideas. Innovation. '),
                        TextSpan(
                          text: 'Impact.',
                          style: TextStyle(color: brandOrange),
                        ),
                      ],
                    ),
                  );
                },
              ),

              const SizedBox(height: 15),

              const SizedBox(
                width: 620,
                child: Text(
                  'We bring ideas to life through creative design, '
                  'powerful development and innovative technology. '
                  'Explore the services that help businesses move forward.',
                  style: TextStyle(
                    color: Color(0xFF727B8D),
                    fontSize: 15,
                    height: 1.8,
                  ),
                ),
              ),

              const SizedBox(height: 42),

              LayoutBuilder(
                builder: (context, constraints) {
                  final width = constraints.maxWidth;

                  if (width < 600) {
                    return Column(
                      children: services.map((service) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: SizedBox(
                            width: double.infinity,
                            height: 430,
                            child: ServiceBentoCard(
                              service: service,
                            ),
                          ),
                        );
                      }).toList(),
                    );
                  }

                  if (width < 1200) {
                    return Wrap(
                      spacing: 20,
                      runSpacing: 20,
                      children: services.map((service) {
                        return SizedBox(
                          width: (width - 20) / 2,
                          height: 430,
                          child: ServiceBentoCard(
                            service: service,
                          ),
                        );
                      }).toList(),
                    );
                  }

                  return Column(
                    children: [
                      SizedBox(
                        height: 440,
                        child: Row(
                          children: [
                            Expanded(
                              child: ServiceBentoCard(
                                service: services[0],
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: ServiceBentoCard(
                                service: services[1],
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      SizedBox(
                        height: 600,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              child: ServiceBentoCard(
                                service: services[2],
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: Column(
                                children: [
                                  Expanded(
                                    child: ServiceBentoCard(
                                      service: services[3],
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  Expanded(
                                    child: ServiceBentoCard(
                                      service: services[4],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: ServiceBentoCard(
                                service: services[5],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =====================================================
// SERVICE DATA
// =====================================================

class ServiceData {
  final String title;
  final String description;
  final String number;
  final IconData icon;
  final String imagePath;
  final Color accent;
  final List<String> features;

  const ServiceData({
    required this.title,
    required this.description,
    required this.number,
    required this.icon,
    required this.imagePath,
    required this.accent,
    this.features = const [],
  });
}

// =====================================================
// INTERACTIVE SERVICE CARD
// =====================================================

class ServiceBentoCard extends StatefulWidget {
  final ServiceData service;
  final double? height;

  const ServiceBentoCard({
    super.key,
    required this.service,
    this.height,
  });

  @override
  State<ServiceBentoCard> createState() => _ServiceBentoCardState();
}

class _ServiceBentoCardState extends State<ServiceBentoCard> {
  bool hovered = false;

  @override
  Widget build(BuildContext context) {
    final service = widget.service;

    return MouseRegion(
      onEnter: (_) => setState(() => hovered = true),
      onExit: (_) => setState(() => hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutCubic,
        height: widget.height ?? double.infinity,
        width: double.infinity,
        transform: Matrix4.translationValues(
          0,
          hovered ? -7 : 0,
          0,
        ),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: const Color(0xFF101C36),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: hovered ? brandOrange : const Color(0xFFE3E7EF),
            width: hovered ? 1.6 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: hovered
                  ? brandOrange.withOpacity(0.24)
                  : const Color(0xFF101C36).withOpacity(0.08),
              blurRadius: hovered ? 30 : 15,
              spreadRadius: hovered ? 1 : 0,
              offset: Offset(0, hovered ? 15 : 7),
            ),
          ],
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            AnimatedScale(
              scale: hovered ? 1.09 : 1,
              duration: const Duration(milliseconds: 650),
              curve: Curves.easeOutCubic,
              child: Image.asset(
                service.imagePath,
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
                filterQuality: FilterQuality.high,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: const Color(0xFF172541),
                    child: Center(
                      child: Icon(
                        service.icon,
                        color: Colors.white70,
                        size: 65,
                      ),
                    ),
                  );
                },
              ),
            ),

            AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFF101C36).withOpacity(0.10),
                    const Color(0xFF101C36).withOpacity(0.25),
                    const Color(0xFF101C36).withOpacity(
                      hovered ? 0.97 : 0.90,
                    ),
                  ],
                  stops: const [0.0, 0.42, 1.0],
                ),
              ),
            ),

            Positioned(
              left: 19,
              right: 19,
              bottom: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    service.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      height: 1.2,
                      fontWeight: FontWeight.w900,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    service.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.78),
                      fontSize: 12,
                      height: 1.5,
                    ),
                  ),

                  if (service.features.isNotEmpty) ...[
                    const SizedBox(height: 12),

                    Wrap(
                      spacing: 7,
                      runSpacing: 7,
                      children: service.features.map((feature) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.22),
                            ),
                          ),
                          child: Text(
                            feature,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 9,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =====================================================
// ABOUT SECTION
// =====================================================

class AboutSection extends StatefulWidget {
  const AboutSection({super.key});

  @override
  State<AboutSection> createState() => _AboutSectionState();
}

class _AboutSectionState extends State<AboutSection>
    with TickerProviderStateMixin {
  late final AnimationController _tagController;
  late final AnimationController _glowController;

  @override
  void initState() {
    super.initState();

    _tagController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat();

    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _tagController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 85,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final mobile = constraints.maxWidth < 750;

              final content = Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'WHO WE ARE',
                    style: TextStyle(
                      color: brandOrange,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 2,
                      fontSize: 12,
                    ),
                  ),

                  const SizedBox(height: 18),

                  const Text(
                    'Technology that moves your business forward.',
                    style: TextStyle(
                      color: AppTheme.navy,
                      fontSize: 36,
                      height: 1.2,
                      fontWeight: FontWeight.w800,
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'At Bitstorm Solutions, we combine creativity, '
                    'technology and expertise to build digital '
                    'experiences that help businesses grow. '
                    'Our focus is on delivering practical, '
                    'reliable and innovative solutions.',
                    style: TextStyle(
                      color: AppTheme.muted,
                      fontSize: 16,
                      height: 1.8,
                    ),
                  ),

                  const SizedBox(height: 28),

                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: brandOrange,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 26,
                        vertical: 17,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    child: const Text(
                      'DISCOVER MORE',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.7,
                      ),
                    ),
                  ),
                ],
              );

              final visual = ClipRRect(
                borderRadius: BorderRadius.circular(28),
                child: SizedBox(
                  height: 350,
                  width: double.infinity,
                  child: LayoutBuilder(
                    builder: (context, visualConstraints) {
                      final width = visualConstraints.maxWidth;

                      return AnimatedBuilder(
                        animation: Listenable.merge([
                          _tagController,
                          _glowController,
                        ]),
                        builder: (context, child) {
                          final pulse = _glowController.value;
                          final scale = 1.0 + (pulse * 0.12);

                          final developmentFloat =
                              math.sin(
                                _tagController.value * 2 * math.pi,
                              ) * 9;

                          final innovationFloat =
                              math.sin(
                                _tagController.value * 2 * math.pi +
                                    math.pi,
                              ) * 9;

                          return Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.asset(
                                'assets/images/new.jpg',
                                fit: BoxFit.cover,
                                filterQuality: FilterQuality.high,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    color: const Color(0xFF101C36),
                                    child: const Center(
                                      child: Icon(
                                        Icons.image_not_supported_outlined,
                                        size: 55,
                                        color: Colors.white70,
                                      ),
                                    ),
                                  );
                                },
                              ),

                              Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.black.withOpacity(0.10),
                                      const Color(0xFF101C36)
                                          .withOpacity(0.48),
                                    ],
                                  ),
                                ),
                              ),

                              Positioned(
                                left: width < 400 ? 12 : 24,
                                top: 65,
                                child: Transform.translate(
                                  offset: Offset(0, developmentFloat),
                                  child: Transform.scale(
                                    scale: scale,
                                    child: _aboutTag(
                                      Icons.code_rounded,
                                      'Development',
                                      pulse,
                                    ),
                                  ),
                                ),
                              ),

                              Positioned(
                                right: width < 400 ? 12 : 24,
                                bottom: 65,
                                child: Transform.translate(
                                  offset: Offset(0, innovationFloat),
                                  child: Transform.scale(
                                    scale: scale,
                                    child: _aboutTag(
                                      Icons.auto_awesome_rounded,
                                      'Innovation',
                                      pulse,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                ),
              );

              if (mobile) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    content,
                    const SizedBox(height: 40),
                    visual,
                  ],
                );
              }

              return Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    flex: 5,
                    child: content,
                  ),
                  const SizedBox(width: 65),
                  Expanded(
                    flex: 5,
                    child: visual,
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _aboutTag(
    IconData icon,
    String title,
    double pulse,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 19,
        vertical: 15,
      ),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white,
            Color(0xFFEAF5FF),
          ],
        ),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Color.lerp(
            const Color(0xFF8BCBFF),
            const Color(0xFF168BFF),
            pulse,
          )!,
          width: 1.5 + pulse,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF168BFF)
                .withOpacity(0.25 + pulse * 0.45),
            blurRadius: 18 + pulse * 20,
            spreadRadius: 2 + pulse * 3,
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.18),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 35,
            height: 35,
            decoration: BoxDecoration(
              color: const Color(0xFF168BFF)
                  .withOpacity(0.10 + pulse * 0.12),
              borderRadius: BorderRadius.circular(9),
            ),
            child: Icon(
              icon,
              color: const Color(0xFF087BE0),
              size: 23 + pulse * 2,
            ),
          ),

          const SizedBox(width: 10),

          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF101C36),
              fontWeight: FontWeight.w900,
              fontSize: 14,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }
}
