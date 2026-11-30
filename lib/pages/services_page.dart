
import 'package:flutter/material.dart';
import 'dart:math' as math;

import '../widgets/navbar.dart';
import '../widgets/footer.dart';
import '../widgets/brand_section.dart';
import 'landing_page.dart';
import 'portfolio_page.dart';
import 'community_values_page.dart';
import '../pages/career_page.dart';
import '../pages/blog_page.dart';
import '../pages/contact_page.dart';

final GlobalKey _servicesSectionKey = GlobalKey();

class WhatWeDoPage extends StatefulWidget {
  const WhatWeDoPage({super.key});

  @override
  State<WhatWeDoPage> createState() => _WhatWeDoPageState();
}

class _WhatWeDoPageState extends State<WhatWeDoPage> {
  static const Color navy = Color(0xFF101C36);
  static const Color orange = Color(0xFFD97745);
  static const Color lightBg = Color(0xFFF7F8FC);
  static const Color textColor = Color(0xFF596276);

  final ScrollController _scrollController = ScrollController();

  static const List<ServiceItem> services = [
    ServiceItem(
      title: 'Web App Development',
      image: 'assets/images/web.jpg',
      icon: Icons.web_rounded,
      items: [
        'Custom Web Application',
        'E-Commerce Web Development',
        'API Development & Integration',
        'Website Optimization & Security',
        'Website Maintenance & Support',
      ],
    ),
    ServiceItem(
      title: 'Game Development',
      image: 'assets/images/service-game-photo.png',
      icon: Icons.sports_esports_rounded,
      items: [
        'Custom Game Development',
        '2D & 3D Game Design',
        'Multiplayer & Online Game Development',
        'Game Monetization & In-App Purchases',
        'Game Testing & Optimization',
      ],
    ),
    ServiceItem(
      title: 'Mobile App development',
      image: 'assets/images/mobile.jpg',
      icon: Icons.phone_iphone_rounded,
      items: [
        'Custom Mobile App Development',
        'UI/UX Design for Mobile Apps',
        'API & Backend Development',
        'App Monetization & Payment Integration',
        'App Maintenance & Optimization',
      ],
    ),
    ServiceItem(
      title: 'Cloud and hybrid Solutions',
      image: 'assets/images/service-cloud-photo.png',
      icon: Icons.cloud_rounded,
      items: [
        'Cloud Application Development',
        'Hybrid Cloud Solutions',
        'Cloud Migration & Deployment',
        'Serverless Computing & Microservices',
        'Cloud Security & Compliance',
      ],
    ),
    ServiceItem(
      title: 'On Premise IT Solutions',
      image: 'assets/images/service-it-photo.jpg',
      icon: Icons.dns_rounded,
      items: [
        'Server Setup & Management',
        'Network Infrastructure & Security',
        'Data Backup & Disaster Recovery',
        'Enterprise Software Deployment',
        'IT Support & Maintenance',
      ],
    ),
    ServiceItem(
      title: 'Graphic design(UI/UX)',
      image: 'assets/images/graphics.jpg',
      icon: Icons.palette_rounded,
      items: [
        'UI/UX Design for Websites & Apps',
        'Wireframing & Prototyping',
        'Branding & Visual Identity',
        'Graphic Design for Marketing',
        'User Research & Usability Testing',
      ],
    ),
  ];

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _handleNavigation(BuildContext context, String page) {
    switch (page) {
      case 'Home':
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => LandingPage(),
          ),
        );
        break;

      case 'WHO WE ARE':
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => WhoWeArePage(),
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

  void _scrollToServices() {
    final targetContext = _servicesSectionKey.currentContext;

    if (targetContext != null) {
      Scrollable.ensureVisible(
        targetContext,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOutCubic,
        alignment: 0.05,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SelectionArea(
        child: SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            children: [
              NavBar(
                onNavigate: (page) {
                  _handleNavigation(context, page);
                },
              ),
              _heroSection(),
              _showcaseSection(),
              _servicesSection(),
              _contactSection(),
              const FooterSection(),
            ],
          ),
        ),
      ),
    );
  }

  // =====================================================
  // HERO SECTION - WHOLE SECTION FLIPS ONCE
  // =====================================================

  Widget _heroSection() {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 1, end: 0),
      duration: const Duration(milliseconds: 1400),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        final angle = value * 2 * math.pi;

        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.0015)
            ..rotateY(angle),
          child: child,
        );
      },
      child: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF101C36),
              Color(0xFF172B4D),
              Color(0xFF101C36),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isMobile = constraints.maxWidth < 700;

            return Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 24 : 70,
                vertical: isMobile ? 50 : 80,
              ),
              child: isMobile
                  ? Column(
                      children: [
                        _heroContent(true),
                        const SizedBox(height: 40),
                        _heroVisual(),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: _heroContent(false),
                        ),
                        const SizedBox(width: 40),
                        Expanded(
                          child: _heroVisual(),
                        ),
                      ],
                    ),
            );
          },
        ),
      ),
    );
  }

  // =====================================================
  // HERO TEXT AND BUTTONS
  // =====================================================

  Widget _heroContent(bool mobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              height: 2,
              width: 32,
              color: orange,
            ),
            const SizedBox(width: 12),
            const Text(
              'WHAT WE DO',
              style: TextStyle(
                color: orange,
                fontSize: 12,
                fontWeight: FontWeight.w800,
                letterSpacing: 2.8,
              ),
            ),
          ],
        ),
        const SizedBox(height: 28),
        Text(
          'We Build Digital Experiences That Move Businesses Forward.',
          style: TextStyle(
            color: Colors.white,
            fontSize: mobile ? 39 : 55,
            height: 1.13,
            fontWeight: FontWeight.w900,
            letterSpacing: -1.8,
          ),
        ),
        const SizedBox(height: 25),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 540),
          child: Text(
            'Innovative digital solutions designed to help businesses grow, transform and compete. We turn ideas into powerful digital experiences.',
            style: TextStyle(
              color: Colors.white.withOpacity(0.75),
              fontSize: mobile ? 14 : 16,
              height: 1.9,
            ),
          ),
        ),
        const SizedBox(height: 35),
        Wrap(
          spacing: 14,
          runSpacing: 14,
          children: [
            ElevatedButton(
              onPressed: _scrollToServices,
              style: ElevatedButton.styleFrom(
                backgroundColor: orange,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 19,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'EXPLORE SERVICES',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.8,
                      fontSize: 11,
                    ),
                  ),
                  SizedBox(width: 12),
                  Icon(Icons.arrow_forward_rounded, size: 17),
                ],
              ),
            ),
            OutlinedButton(
              onPressed: _scrollToServices,
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: BorderSide(
                  color: Colors.white.withOpacity(0.55),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 19,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "LET'S TALK",
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.8,
                      fontSize: 11,
                    ),
                  ),
                  SizedBox(width: 10),
                  Icon(Icons.north_east_rounded, size: 16),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 45),
        Wrap(
          spacing: 20,
          runSpacing: 12,
          children: const [
            _HeroTag(
              icon: Icons.language_rounded,
              label: 'Web',
            ),
            _HeroTag(
              icon: Icons.phone_android_rounded,
              label: 'Mobile',
            ),
            _HeroTag(
              icon: Icons.cloud_outlined,
              label: 'Cloud',
            ),
          ],
        ),
      ],
    );
  }

  // =====================================================
  // HERO IMAGE COLLAGE
  // =====================================================

  Widget _heroVisual() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        return SizedBox(
          height: 460,
          width: double.infinity,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                left: 0,
                top: 35,
                width: width * 0.77,
                height: 315,
                child: _HeroImageCard(
                  imagePath: 'assets/images/web.jpg',
                  radius: 16,
                ),
              ),
              Positioned(
                right: 0,
                top: 0,
                width: width * 0.43,
                height: 190,
                child: _HeroImageCard(
                  imagePath: 'assets/images/mobile.jpg',
                  radius: 14,
                ),
              ),
              Positioned(
                right: 0,
                bottom: 25,
                width: width * 0.49,
                height: 190,
                child: _HeroImageCard(
                  imagePath: 'assets/images/graphics.jpg',
                  radius: 14,
                ),
              ),

              Positioned(
                left: 8,
                bottom: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 17,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.18),
                        blurRadius: 25,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const CircleAvatar(
                        radius: 19,
                        backgroundColor: Color(0xFFFFEEE5),
                        child: Icon(
                          Icons.auto_awesome_rounded,
                          color: Color(0xFFD97745),
                          size: 21,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const _PulsingDot(size: 8),
                              const SizedBox(width: 7),
                              const Text(
                                'Digital Solutions',
                                style: TextStyle(
                                  color: Color(0xFF101C36),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 3),
                          const Text(
                            'Built for your future',
                            style: TextStyle(
                              color: Color(0xFF596276),
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              Positioned(
                right: 10,
                bottom: 225,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const _PulsingDot(size: 9),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        color: orange,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text(
                        'CREATIVE TECHNOLOGY',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // =====================================================
  // OUR EXPERTISE - ANIMATED BRAND LOGOS
  // =====================================================

  Widget _showcaseSection() {
    return Container(
      width: double.infinity,
      color: const Color(0xFFF8F9FC),
      padding: const EdgeInsets.only(
        left: 24,
        right: 24,
        top: 75,
        bottom: 45,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'OUR EXPERTISE',
                style: TextStyle(
                  color: orange,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 2.5,
                ),
              ),
              const SizedBox(height: 15),
              const Text(
                'Building Future-Ready Solutions for Your Business Success',
                style: TextStyle(
                  color: navy,
                  fontSize: 32,
                  height: 1.2,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 25),

              // Same animated logos used on Landing Page.
              // Only the portfolio heading is hidden here.
              const BrandSection(
                showHeader: false,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // =====================================================
  // SERVICES SECTION
  // =====================================================

  Widget _servicesSection() {
    return Container(
      key: _servicesSectionKey,
      width: double.infinity,
      color: lightBg,
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 90,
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
                    height: 3,
                    width: 30,
                    decoration: BoxDecoration(
                      color: orange,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'OUR SERVICES',
                    style: TextStyle(
                      color: orange,
                      fontWeight: FontWeight.w900,
                      fontSize: 12,
                      letterSpacing: 2.5,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              LayoutBuilder(
                builder: (context, constraints) {
                  final mobile = constraints.maxWidth < 650;

                  return Text(
                    'Our exclusive services',
                    style: TextStyle(
                      color: navy,
                      fontSize: mobile ? 34 : 48,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -1.4,
                    ),
                  );
                },
              ),
              const SizedBox(height: 17),
              const SizedBox(
                width: 750,
                child: Text(
                  'We bet on brands that shift categories and add value to people’s lives; and on founders who are motivated to shape',
                  style: TextStyle(
                    color: textColor,
                    fontSize: 15,
                    height: 1.9,
                  ),
                ),
              ),
              const SizedBox(height: 55),
              ...List.generate(services.length, (index) {
                final service = services[index];

                return Padding(
                  padding: const EdgeInsets.only(bottom: 35),
                  child: _ServiceSection(
                    key: ValueKey('service_$index'),
                    service: service,
                    reverse: index.isOdd,
                    scrollController: _scrollController,
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  // =====================================================
  // CONTACT SECTION
  // =====================================================

  Widget _contactSection() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(
        horizontal: 22,
        vertical: 85,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 25,
        vertical: 65,
      ),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFFF7F8FC),
            Color(0xFFFFF5EF),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: orange.withOpacity(0.18),
        ),
      ),
      child: Column(
        children: [
          const Text(
            'GET STARTED NOW',
            style: TextStyle(
              color: orange,
              fontSize: 12,
              fontWeight: FontWeight.w800,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Get started now',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: navy,
              fontSize: 38,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 18),
          const SizedBox(
            width: 650,
            child: Text(
              'If you would like to work with us or just want to get in touch, we’d love to hear from you!',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: textColor,
                fontSize: 15,
                height: 1.8,
              ),
            ),
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: orange,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(
                horizontal: 35,
                vertical: 19,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5),
              ),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'CONTACT US',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1,
                  ),
                ),
                SizedBox(width: 12),
                Icon(Icons.arrow_forward, size: 17),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================
// PULSING HERO DOT
// =====================================================

class _PulsingDot extends StatefulWidget {
  final double size;

  const _PulsingDot({
    this.size = 17,
  });

  @override
  State<_PulsingDot> createState() => _PulsingDotState();
}

class _PulsingDotState extends State<_PulsingDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final scale = 0.75 + (_controller.value * 0.45);
        final opacity = 0.55 + (_controller.value * 0.45);

        return Transform.scale(
          scale: scale,
          child: Container(
            height: widget.size,
            width: widget.size,
            decoration: BoxDecoration(
              color: const Color(0xFFD97745).withOpacity(opacity),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFD97745).withOpacity(
                    opacity * 0.55,
                  ),
                  blurRadius: widget.size + 5,
                  spreadRadius: widget.size / 5,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// =====================================================
// HERO TAG
// =====================================================

class _HeroTag extends StatelessWidget {
  final IconData icon;
  final String label;

  const _HeroTag({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: const Color(0xFFD97745),
          size: 17,
        ),
        const SizedBox(width: 7),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.8),
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

// =====================================================
// HERO IMAGE CARD
// =====================================================

class _HeroImageCard extends StatefulWidget {
  final String imagePath;
  final double radius;

  const _HeroImageCard({
    required this.imagePath,
    required this.radius,
  });

  @override
  State<_HeroImageCard> createState() => _HeroImageCardState();
}

class _HeroImageCardState extends State<_HeroImageCard> {
  bool hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => hovered = true),
      onExit: (_) => setState(() => hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        transform: Matrix4.translationValues(
          0,
          hovered ? -7 : 0,
          0,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFF243D61),
          borderRadius: BorderRadius.circular(widget.radius),
          border: Border.all(
            color: Colors.white.withOpacity(0.18),
            width: 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(
                hovered ? 0.28 : 0.17,
              ),
              blurRadius: hovered ? 28 : 17,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: AnimatedScale(
          scale: hovered ? 1.08 : 1,
          duration: const Duration(milliseconds: 600),
          child: Image.asset(
            widget.imagePath,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return const Center(
                child: Icon(
                  Icons.image_not_supported_outlined,
                  color: Colors.white70,
                  size: 40,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

// =====================================================
// SERVICE MODEL
// =====================================================

class ServiceItem {
  final String title;
  final String image;
  final IconData icon;
  final List<String> items;

  const ServiceItem({
    required this.title,
    required this.image,
    required this.icon,
    required this.items,
  });
}

// =====================================================
// SERVICE SECTION WITH SCROLL FLIP ANIMATION
// =====================================================

class _ServiceSection extends StatefulWidget {
  final ServiceItem service;
  final bool reverse;
  final ScrollController scrollController;

  const _ServiceSection({
    super.key,
    required this.service,
    required this.reverse,
    required this.scrollController,
  });

  @override
  State<_ServiceSection> createState() => _ServiceSectionState();
}

class _ServiceSectionState extends State<_ServiceSection>
    with SingleTickerProviderStateMixin {
  bool hovered = false;
  bool _hasAnimated = false;

  final GlobalKey _visibilityKey = GlobalKey();

  late final AnimationController _flipController;
  late final Animation<double> _flipAnimation;
  late final Animation<double> _fadeAnimation;

  static const Color navy = Color(0xFF101C36);
  static const Color orange = Color(0xFFD97745);
  static const Color textColor = Color(0xFF596276);

  @override
  void initState() {
    super.initState();

    _flipController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _flipAnimation = CurvedAnimation(
      parent: _flipController,
      curve: Curves.easeOutCubic,
    );

    _fadeAnimation = CurvedAnimation(
      parent: _flipController,
      curve: const Interval(
        0.1,
        1.0,
        curve: Curves.easeOut,
      ),
    );

    widget.scrollController.addListener(_checkVisibility);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkVisibility();
    });
  }

  @override
  void didUpdateWidget(covariant _ServiceSection oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.scrollController != widget.scrollController) {
      oldWidget.scrollController.removeListener(_checkVisibility);
      widget.scrollController.addListener(_checkVisibility);
      _checkVisibility();
    }
  }

  @override
  void dispose() {
    widget.scrollController.removeListener(_checkVisibility);
    _flipController.dispose();
    super.dispose();
  }

  void _checkVisibility() {
    if (!mounted || _hasAnimated) return;

    final renderObject =
        _visibilityKey.currentContext?.findRenderObject();

    if (renderObject is! RenderBox || !renderObject.hasSize) {
      return;
    }

    final position = renderObject.localToGlobal(Offset.zero);
    final top = position.dy;
    final bottom = top + renderObject.size.height;
    final screenHeight = MediaQuery.of(context).size.height;

    if (top < screenHeight * 0.90 && bottom > 0) {
      _hasAnimated = true;
      _flipController.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final mobile = constraints.maxWidth < 750;

        final image = _serviceImage();
        final content = _serviceContent();

        Widget serviceLayout;

        if (mobile) {
          serviceLayout = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              image,
              const SizedBox(height: 28),
              content,
            ],
          );
        } else {
          serviceLayout = Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: widget.reverse
                ? [
                    Expanded(child: content),
                    const SizedBox(width: 55),
                    Expanded(child: image),
                  ]
                : [
                    Expanded(child: image),
                    const SizedBox(width: 55),
                    Expanded(child: content),
                  ],
          );
        }

        return AnimatedBuilder(
          animation: _flipController,
          builder: (context, child) {
            final progress = _flipAnimation.value;
            final remaining = 1 - progress;

            return Opacity(
              opacity: _hasAnimated ? _fadeAnimation.value : 0.0,
              child: Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.0015)
                  ..translate(0.0, 65.0 * remaining)
                  ..rotateX(1.15 * remaining),
                child: child,
              ),
            );
          },
          child: KeyedSubtree(
            key: _visibilityKey,
            child: serviceLayout,
          ),
        );
      },
    );
  }

  Widget _serviceImage() {
    return MouseRegion(
      onEnter: (_) => setState(() => hovered = true),
      onExit: (_) => setState(() => hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        height: 340,
        width: double.infinity,
        transform: Matrix4.translationValues(
          0,
          hovered ? -6 : 0,
          0,
        ),
        decoration: BoxDecoration(
          color: navy,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: navy.withOpacity(hovered ? 0.18 : 0.08),
              blurRadius: hovered ? 28 : 16,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          fit: StackFit.expand,
          children: [
            AnimatedScale(
              scale: hovered ? 1.08 : 1,
              duration: const Duration(milliseconds: 600),
              child: Image.asset(
                widget.service.image,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Center(
                    child: Icon(
                      widget.service.icon,
                      color: Colors.white70,
                      size: 75,
                    ),
                  );
                },
              ),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    navy.withOpacity(0.65),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 22,
              bottom: 22,
              child: Icon(
                widget.service.icon,
                color: Colors.white,
                size: 35,
              ),
            ),
            Positioned(
              right: 20,
              top: 20,
              child: Container(
                height: 42,
                width: 42,
                decoration: BoxDecoration(
                  color: orange,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.arrow_outward_rounded,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _serviceContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 3,
          width: 35,
          color: orange,
        ),
        const SizedBox(height: 20),
        Text(
          widget.service.title,
          style: const TextStyle(
            color: navy,
            fontSize: 30,
            height: 1.2,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.7,
          ),
        ),
        const SizedBox(height: 28),
        ...widget.service.items.map((item) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 17),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.check_circle_rounded,
                  color: orange,
                  size: 19,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    item,
                    style: const TextStyle(
                      color: textColor,
                      fontSize: 14,
                      height: 1.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}
