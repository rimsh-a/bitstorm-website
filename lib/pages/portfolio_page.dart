import 'package:flutter/material.dart';
import 'dart:math' as math;

import '../widgets/navbar.dart';
import '../widgets/footer.dart';
import 'landing_page.dart';
import '../pages/services_page.dart';
import '../pages/community_values_page.dart';
import '../pages/career_page.dart';
import '../pages/blog_page.dart';
import '../pages/contact_page.dart';

class WhoWeArePage extends StatelessWidget {
  const WhoWeArePage({super.key});

  static const Color navy = Color(0xFF101C36);
  static const Color orange = Color(0xFFD97745);
  static const Color lightBg = Color(0xFFF7F8FC);
  static const Color textColor = Color(0xFF596276);

  void _handleNavigation(BuildContext context, String page) {
    switch (page) {
      case 'Home':
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const LandingPage(),
          ),
        );
        break;
      case 'WHAT WE DO':
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) =>  WhatWeDoPage(),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SelectionArea(
        child:SingleChildScrollView(
        child: Column(
          children: [
            NavBar(
              onNavigate: (page) {
                _handleNavigation(context, page);
              },
            ),
            _heroSection(context),
            _whoWeAreSection(context),
            _philosophySection(context),
            _statisticsSection(context),
            _qualitySection(context),
            _approachSection(context),
            _contactSection(context),
            const FooterSection(),
          ],
        ),
      ),
      ),
    );
  }

  // --------------------------------------------------
  // HERO SECTION
  // --------------------------------------------------

  Widget _heroSection(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 750;

        return Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF101C36),
                Color(0xFF192C4B),
                Color(0xFF243D61),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                right: -120,
                top: -120,
                child: Container(
                  height: 350,
                  width: 350,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: orange.withOpacity(0.07),
                  ),
                ),
              ),
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1250),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: isMobile ? 22 : 65,
                      vertical: isMobile ? 65 : 90,
                    ),
                    child: isMobile
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _heroText(isMobile: true),
                              const SizedBox(height: 55),
                              _heroImage(),
                            ],
                          )
                        : Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                flex: 5,
                                child: _heroText(),
                              ),
                              const SizedBox(width: 45),
                              Expanded(
                                flex: 6,
                                child: _heroImage(),
                              ),
                            ],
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

  Widget _heroText({bool isMobile = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(width: 32, height: 2, color: orange),
            const SizedBox(width: 12),
            const Text(
              'WHO WE ARE',
              style: TextStyle(
                color: orange,
                fontSize: 12,
                fontWeight: FontWeight.w800,
                letterSpacing: 2.5,
              ),
            ),
          ],
        ),
        const SizedBox(height: 28),
        RichText(
          text: TextSpan(
            style: TextStyle(
              color: Colors.white,
              fontSize: isMobile ? 39 : 55,
              height: 1.15,
              fontWeight: FontWeight.w900,
              letterSpacing: -1.7,
            ),
            children: const [
              TextSpan(text: 'We Create '),
              TextSpan(
                text: 'Digital\n',
                style: TextStyle(color: orange),
              ),
              TextSpan(text: 'Experiences That\n'),
              TextSpan(text: 'Move '),
              TextSpan(
                text: 'Business.',
                style: TextStyle(color: orange),
              ),
            ],
          ),
        ),
        const SizedBox(height: 23),
        Text(
          'We are a team of creative thinkers, developers '
          'and innovators turning ambitious ideas into '
          'powerful digital experiences.',
          style: TextStyle(
            color: Colors.white.withOpacity(0.72),
            fontSize: 15,
            height: 1.9,
          ),
        ),
        const SizedBox(height: 32),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: orange,
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(
              horizontal: 28,
              vertical: 19,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'EXPLORE OUR STORY',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.8,
                  fontSize: 12,
                ),
              ),
              SizedBox(width: 12),
              Icon(Icons.arrow_forward, size: 17),
            ],
          ),
        ),
        const SizedBox(height: 40),
        Wrap(
          spacing: 20,
          runSpacing: 14,
          children: [
            _heroHighlight(Icons.lightbulb_outline, 'Innovation'),
            _heroHighlight(Icons.code_rounded, 'Development'),
            _heroHighlight(Icons.auto_awesome, 'Creativity'),
          ],
        ),
      ],
    );
  }

  Widget _heroImage() {
    return const HeroImageParallax();
  }

  Widget _heroHighlight(IconData icon, String title) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 17, color: orange),
        const SizedBox(width: 7),
        Text(
          title,
          style: TextStyle(
            color: Colors.white.withOpacity(0.78),
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  // --------------------------------------------------
  // WHO WE ARE SECTION
  // --------------------------------------------------

  Widget _whoWeAreSection(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 750;

        return Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 22 : 70,
            vertical: 95,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: isMobile
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _whoImages(),
                        const SizedBox(height: 40),
                        _whoText(),
                      ],
                    )
                  : Row(
                      children: [
                        Expanded(child: _whoImages()),
                        const SizedBox(width: 75),
                        Expanded(child: _whoText()),
                      ],
                    ),
            ),
          ),
        );
      },
    );
  }

  Widget _whoImages() {
    return SizedBox(
      height: 430,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            right: 55,
            bottom: 45,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: _image('assets/images/about-innovation.jpg'),
            ),
          ),
          Positioned(
            right: 0,
            bottom: 0,
            width: 190,
            height: 190,
            child: Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: navy.withOpacity(0.12),
                    blurRadius: 25,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(13),
                child: _image('assets/images/career-projects.jpg'),
              ),
            ),
          ),
          Positioned(
            left: 18,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 13,
              ),
              decoration: BoxDecoration(
                color: orange,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                'Ideas into Impact',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _whoText() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionLabel('01. WHO WE ARE'),
        const SizedBox(height: 18),
        const Text(
          'Technology that transforms businesses.',
          style: TextStyle(
            color: navy,
            fontSize: 35,
            height: 1.2,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 22),
        const Text(
          'We specialize in transforming businesses with '
          'enterprise-grade software solutions tailored to their needs. '
          'With a legacy of technical excellence, a global team of '
          'experts, and a passion for innovation, we help organizations '
          'thrive in an ever-evolving digital landscape.',
          style: TextStyle(
            color: textColor,
            fontSize: 15,
            height: 1.9,
          ),
        ),
        const SizedBox(height: 28),
        _textLink('Explore us more'),
      ],
    );
  }

  // --------------------------------------------------
  // PHILOSOPHY SECTION
  // --------------------------------------------------

  Widget _philosophySection(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 750;

        return Container(
          width: double.infinity,
          color: lightBg,
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 22 : 70,
            vertical: 90,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: isMobile
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _philosophyText(),
                        const SizedBox(height: 30),
                        const PhilosophyGraph(),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: 5,
                          child: _philosophyText(),
                        ),
                        const SizedBox(width: 35),
                        const Expanded(
                          flex: 6,
                          child: PhilosophyGraph(),
                        ),
                      ],
                    ),
            ),
          ),
        );
      },
    );
  }

  Widget _philosophyText() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionLabel('02. OUR PHILOSOPHY'),
        const SizedBox(height: 18),
        const Text(
          'Innovation begins with people.',
          style: TextStyle(
            color: navy,
            fontSize: 36,
            height: 1.2,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'At Bitstorm, our philosophy is straightforward — '
          'empowering individuals and businesses through cutting-edge '
          'innovation. We are committed to fostering collaboration, '
          'nurturing talent, and delivering impactful solutions that '
          'drive growth and success for our clients and communities '
          'across the globe.',
          style: TextStyle(
            color: textColor,
            fontSize: 15,
            height: 1.9,
          ),
        ),
      ],
    );
  }

  // --------------------------------------------------
  // STATISTICS SECTION
  // --------------------------------------------------

  Widget _statisticsSection(BuildContext context) {
    return const StatisticsSection(
      backgroundColor: lightBg,
      ringColor: orange,
      textColor: navy,
    );
  }

  // --------------------------------------------------
  // QUALITY SECTION
  // --------------------------------------------------

  Widget _qualitySection(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 750;

        return Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 22 : 70,
            vertical: 95,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: isMobile
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _qualityImage(),
                        const SizedBox(height: 35),
                        _qualityText(),
                      ],
                    )
                  : Row(
                      children: [
                        Expanded(child: _qualityImage()),
                        const SizedBox(width: 70),
                        Expanded(child: _qualityText()),
                      ],
                    ),
            ),
          ),
        );
      },
    );
  }

  Widget _qualityImage() {
    return const PixelRevealImage(
      assetPath: 'assets/images/career-growth.jpg',
      height: 370,
    );
  }

  Widget _qualityText() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionLabel('OUR PROMISE'),
        const SizedBox(height: 18),
        const Text(
          'We believe in quality, not quantity!',
          style: TextStyle(
            color: navy,
            fontSize: 37,
            height: 1.2,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'At Bitstorm, we prioritize quality over quantity in '
          'everything we do. Our focus is on delivering high-value '
          'solutions rather than mass-producing generic services. '
          'By emphasizing precision, innovation, and excellence, '
          'we ensure that every project meets high standards and '
          'creates real impact for our clients.',
          style: TextStyle(
            color: textColor,
            fontSize: 15,
            height: 1.9,
          ),
        ),
      ],
    );
  }

  // --------------------------------------------------
  // OUR APPROACH SECTION
  // --------------------------------------------------

  Widget _approachSection(BuildContext context) {
    return const InteractiveWorkflowSection();
  }

  // --------------------------------------------------
  // CONTACT CTA SECTION
  // --------------------------------------------------

  Widget _contactSection(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(
        horizontal: 22,
        vertical: 85,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 30,
        vertical: 60,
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
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: orange.withOpacity(0.18),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: navy.withOpacity(0.06),
            blurRadius: 30,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            'START YOUR EXPERIENCE WITH BITSTORM',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: orange,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Ready to build something great?',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: navy,
              fontSize: 34,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'If you would like to work with us or just want to get in touch, '
            'we would love to hear from you!',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: textColor,
              fontSize: 15,
              height: 1.7,
            ),
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: orange,
              foregroundColor: Colors.white,
              elevation: 3,
              shadowColor: orange.withOpacity(0.25),
              padding: const EdgeInsets.symmetric(
                horizontal: 32,
                vertical: 17,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(9),
              ),
            ),
            child: const Text(
              'CONTACT US',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // COMMON WIDGETS
  // --------------------------------------------------

  Widget _sectionLabel(String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(height: 2, width: 25, color: orange),
        const SizedBox(width: 10),
        Text(
          text,
          style: const TextStyle(
            color: orange,
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _textLink(String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          text,
          style: const TextStyle(
            color: navy,
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
        const SizedBox(width: 10),
        const Icon(
          Icons.arrow_forward_rounded,
          color: orange,
          size: 20,
        ),
      ],
    );
  }

  Widget _image(
    String path, {
    BoxFit fit = BoxFit.cover,
  }) {
    return Image.asset(
      path,
      width: double.infinity,
      height: double.infinity,
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: const Color(0xFFE8ECF3),
          alignment: Alignment.center,
          child: const Icon(
            Icons.image_outlined,
            color: Color(0xFF8993A5),
            size: 45,
          ),
        );
      },
    );
  }
}

// =====================================================
// HERO IMAGE - CONTINUOUS GLOW + MOUSE PARALLAX
// =====================================================

class HeroImageParallax extends StatefulWidget {
  const HeroImageParallax({super.key});

  @override
  State<HeroImageParallax> createState() =>
      _HeroImageParallaxState();
}

class _HeroImageParallaxState extends State<HeroImageParallax>
    with SingleTickerProviderStateMixin {
  static const Color orange = Color(0xFFD97745);

  late final AnimationController _glowController;

  Offset _mouseOffset = Offset.zero;

  @override
  void initState() {
    super.initState();

    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isSmall = constraints.maxWidth < 400;
        final imageHeight = isSmall ? 320.0 : 430.0;

        return MouseRegion(
          onHover: (event) {
            final width = constraints.maxWidth;
            final height = imageHeight + 35;

            if (width <= 0 || height <= 0) return;

            final dx =
                ((event.localPosition.dx / width) - 0.5) * 2;

            final dy =
                ((event.localPosition.dy / height) - 0.5) * 2;

            setState(() {
              _mouseOffset = Offset(
                dx.clamp(-1.0, 1.0),
                dy.clamp(-1.0, 1.0),
              );
            });
          },
          onExit: (_) {
            setState(() {
              _mouseOffset = Offset.zero;
            });
          },
          child: SizedBox(
            height: imageHeight + 35,
            width: double.infinity,
            child: AnimatedBuilder(
              animation: _glowController,
              builder: (context, child) {
                final glow = Curves.easeInOut.transform(
                  _glowController.value,
                );

                final glowOpacity = 0.12 + (glow * 0.28);
                final glowBlur = 14.0 + (glow * 20.0);

                final mainOffset = Offset(
                  -_mouseOffset.dx * 9,
                  -_mouseOffset.dy * 9,
                );

                final smallOffset = Offset(
                  _mouseOffset.dx * 13,
                  _mouseOffset.dy * 13,
                );

                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      top: 5,
                      right: 5,
                      child: Container(
                        height: imageHeight - 10,
                        width: constraints.maxWidth * 0.78,
                        decoration: BoxDecoration(
                          color: orange.withOpacity(0.20),
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                              color: orange.withOpacity(glowOpacity),
                              blurRadius: glowBlur,
                              spreadRadius: glow * 2,
                            ),
                          ],
                        ),
                      ),
                    ),

                    Positioned(
                      left: 0,
                      top: 25,
                      right: constraints.maxWidth * 0.12,
                      bottom: 20,
                      child: Transform.translate(
                        offset: mainOffset,
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(9),
                            border: Border.all(
                              color: orange.withOpacity(
                                0.35 + (glow * 0.65),
                              ),
                              width: 1.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: orange.withOpacity(
                                  glowOpacity * 0.8,
                                ),
                                blurRadius: glowBlur,
                                spreadRadius: glow * 1.5,
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.asset(
                              'assets/images/hero_orbit.jpg',
                              width: double.infinity,
                              height: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder:
                                  (context, error, stackTrace) {
                                return Container(
                                  color: const Color(0xFFE8ECF3),
                                  alignment: Alignment.center,
                                  child: const Icon(
                                    Icons.image_outlined,
                                    color: Color(0xFF8993A5),
                                    size: 45,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ),

                    Positioned(
                      right: 0,
                      bottom: 0,
                      width: constraints.maxWidth * 0.43,
                      height: imageHeight * 0.43,
                      child: Transform.translate(
                        offset: smallOffset,
                        child: Container(
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: orange,
                            borderRadius: BorderRadius.circular(9),
                            boxShadow: [
                              BoxShadow(
                                color: orange.withOpacity(
                                  0.35 + glow * 0.40,
                                ),
                                blurRadius: 18 + glow * 18,
                                spreadRadius: glow * 2,
                                offset: const Offset(0, 10),
                              ),
                              BoxShadow(
                                color: Colors.black.withOpacity(0.25),
                                blurRadius: 22,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: Image.asset(
                              'assets/images/new.jpg',
                              width: double.infinity,
                              height: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder:
                                  (context, error, stackTrace) {
                                return Container(
                                  color: const Color(0xFFE8ECF3),
                                  alignment: Alignment.center,
                                  child: const Icon(
                                    Icons.image_outlined,
                                    color: Color(0xFF8993A5),
                                    size: 35,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ),

                    Positioned(
                      left: 12,
                      top: 0,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 11,
                        ),
                        decoration: BoxDecoration(
                          color: orange,
                          borderRadius: BorderRadius.circular(5),
                          boxShadow: [
                            BoxShadow(
                              color: orange.withOpacity(
                                0.25 + glow * 0.35,
                              ),
                              blurRadius: 18 + glow * 12,
                            ),
                          ],
                        ),
                        child: const Text(
                          'CREATIVE DIGITAL STUDIO',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: 9,
                            letterSpacing: 1.1,
                          ),
                        ),
                      ),
                    ),

                    Positioned(
                      right: 0,
                      top: 45,
                      child: Container(
                        width: 3,
                        height: 65,
                        decoration: BoxDecoration(
                          color: orange,
                          boxShadow: [
                            BoxShadow(
                              color: orange.withOpacity(glowOpacity),
                              blurRadius: glowBlur,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }
}

// =====================================================
// STATISTICS SECTION - ONE-TIME CIRCLE FILL ANIMATION
// =====================================================

class StatisticsSection extends StatefulWidget {
  final Color backgroundColor;
  final Color ringColor;
  final Color textColor;

  const StatisticsSection({
    super.key,
    required this.backgroundColor,
    required this.ringColor,
    required this.textColor,
  });

  @override
  State<StatisticsSection> createState() =>
      _StatisticsSectionState();
}

class _StatisticsSectionState extends State<StatisticsSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _countController;

  final GlobalKey _sectionKey = GlobalKey();

  ScrollPosition? _scrollPosition;
  bool _hasStarted = false;

  @override
  void initState() {
    super.initState();

    // This controller runs only once when the section becomes visible.
    _countController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final newPosition = Scrollable.maybeOf(context)?.position;

    if (_scrollPosition != newPosition) {
      _scrollPosition?.removeListener(_checkVisibility);
      _scrollPosition = newPosition;
      _scrollPosition?.addListener(_checkVisibility);
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkVisibility();
    });
  }

  void _checkVisibility() {
    if (!mounted || _hasStarted) return;

    final renderObject =
        _sectionKey.currentContext?.findRenderObject();

    if (renderObject is! RenderBox || !renderObject.hasSize) {
      return;
    }

    final top = renderObject.localToGlobal(Offset.zero).dy;
    final bottom = top + renderObject.size.height;
    final screenHeight = MediaQuery.of(context).size.height;

    final isVisible =
        top < screenHeight * 0.85 &&
        bottom > screenHeight * 0.15;

    if (isVisible) {
      _hasStarted = true;

      // Numbers and circles fill once, then remain static.
      _countController.forward();
    }
  }

  @override
  void dispose() {
    _scrollPosition?.removeListener(_checkVisibility);
    _countController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      key: _sectionKey,
      width: double.infinity,
      color: widget.backgroundColor,
      padding: const EdgeInsets.symmetric(
        horizontal: 22,
        vertical: 85,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Column(
            children: [
              Text(
                'OUR ACHIEVEMENTS',
                style: TextStyle(
                  color: widget.ringColor,
                  fontSize: 13,
                  letterSpacing: 3,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 15),
              Text(
                'Numbers That Speak',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: widget.textColor,
                  fontSize: 34,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 55),
              LayoutBuilder(
                builder: (context, constraints) {
                  final isMobile = constraints.maxWidth < 600;

                  final itemWidth = isMobile
                      ? (constraints.maxWidth - 24) / 2
                      : (constraints.maxWidth - 48) / 3;

                  return Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 24,
                    runSpacing: 45,
                    children: [
                      SizedBox(
                        width: itemWidth,
                        child: _statItem(
                          value: 100,
                          suffix: '+',
                          progress: 1.0,
                          label: 'Projects',
                        ),
                      ),
                      SizedBox(
                        width: itemWidth,
                        child:_statItem(
  value: 99,
  suffix: '%',
  progress: 0.95,
  label: 'Success Rate',
),
                      ),
                      SizedBox(
                        width: itemWidth,
                        child: _statItem(
  value: 60,
  suffix: '+',
  progress: 0.60,
  label: 'Satisfied Clients',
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

  Widget _statItem({
    required int value,
    required String suffix,
    required double progress,
    required String label,
  }) {
    return Column(
      children: [
        AnimatedBuilder(
          animation: _countController,
          builder: (context, child) {
            final countValue = Curves.easeOutCubic.transform(
              _countController.value,
            );

            final currentNumber = (value * countValue).round();

            // Ring fills from 0 to its final progress only once.
            final ringProgress =
    (progress * countValue).clamp(0.0, 1.0);

            return CustomPaint(
              size: const Size(155, 155),
              painter: _CircularProgressPainter(
                progress: ringProgress,
                ringColor: widget.ringColor,
                startAngle: -math.pi / 2,
              ),
              child: SizedBox(
                width: 155,
                height: 155,
                child: Center(
                  child: Text(
                    '$currentNumber$suffix',
                    style: TextStyle(
                      color: widget.textColor,
                      fontSize: 34,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 20),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: widget.textColor,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

// =====================================================
// CIRCULAR PROGRESS PAINTER
// =====================================================

class _CircularProgressPainter extends CustomPainter {
  final double progress;
  final Color ringColor;
  final double startAngle;

  _CircularProgressPainter({
    required this.progress,
    required this.ringColor,
    required this.startAngle,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const strokeWidth = 9.0;

    final center = Offset(
      size.width / 2,
      size.height / 2,
    );

    final radius = (size.width - strokeWidth) / 2;

    final rect = Rect.fromCircle(
      center: center,
      radius: radius,
    );

    final backgroundPaint = Paint()
      ..color = ringColor.withOpacity(0.12)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    final progressPaint = Paint()
      ..color = ringColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, backgroundPaint);

    canvas.drawArc(
      rect,
      startAngle,
      2 * math.pi * progress,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(
    covariant _CircularProgressPainter oldDelegate,
  ) {
    return oldDelegate.progress != progress ||
        oldDelegate.ringColor != ringColor ||
        oldDelegate.startAngle != startAngle;
  }
}

// =====================================================
// PHILOSOPHY GRAPH
// =====================================================

class PhilosophyGraph extends StatefulWidget {
  const PhilosophyGraph({super.key});

  @override
  State<PhilosophyGraph> createState() => _PhilosophyGraphState();
}

class _PhilosophyGraphState extends State<PhilosophyGraph>
    with TickerProviderStateMixin {
  late final AnimationController _growthController;
  late final AnimationController _waveController;

  @override
  void initState() {
    super.initState();

    _growthController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    )..forward();

    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 7),
    )..repeat();
  }

  @override
  void dispose() {
    _growthController.dispose();
    _waveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 360,
      child: AnimatedBuilder(
        animation: Listenable.merge([
          _growthController,
          _waveController,
        ]),
        builder: (context, child) {
          return CustomPaint(
            painter: _PhilosophyGraphPainter(
              progress: Curves.easeOutCubic.transform(
                _growthController.value,
              ),
              waveProgress: _waveController.value,
            ),
            child: const SizedBox.expand(),
          );
        },
      ),
    );
  }
}

class _PhilosophyGraphPainter extends CustomPainter {
  final double progress;
  final double waveProgress;

  _PhilosophyGraphPainter({
    required this.progress,
    required this.waveProgress,
  });

  final Color orange = const Color(0xFFE8753D);
  final Color blue = const Color(0xFF4777A8);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final gridPaint = Paint()
      ..color = const Color(0xFF233B59).withOpacity(0.09)
      ..strokeWidth = 0.7;

    for (double x = 15; x < w; x += 35) {
      for (double y = 20; y < h; y += 35) {
        canvas.drawCircle(Offset(x, y), 1, gridPaint);
      }
    }

    for (int i = 0; i < 3; i++) {
      final wavePath = Path();
      final baseY = h * (0.76 + i * 0.055);
      final amplitude = 9.0 + i * 5;

      for (double x = 0; x <= w; x += 3) {
        final y = baseY +
            math.sin(
              (x / w * 2 * math.pi) +
                  (waveProgress * 2 * math.pi) +
                  i * 1.2,
            ) *
                amplitude;

        if (x == 0) {
          wavePath.moveTo(x, y);
        } else {
          wavePath.lineTo(x, y);
        }
      }

      final wavePaint = Paint()
        ..color = (i == 1 ? orange : blue)
            .withOpacity(i == 1 ? 0.28 : 0.22)
        ..style = PaintingStyle.stroke
        ..strokeWidth = i == 1 ? 2.2 : 1.5;

      canvas.drawPath(wavePath, wavePaint);
    }

    final points = [
      Offset(w * 0.10, h * 0.66),
      Offset(w * 0.49, h * 0.43),
      Offset(w * 0.90, h * 0.17),
    ];

    final growthPath = Path()
      ..moveTo(points[0].dx, points[0].dy)
      ..cubicTo(
        w * 0.22,
        h * 0.65,
        w * 0.30,
        h * 0.47,
        points[1].dx,
        points[1].dy,
      )
      ..cubicTo(
        w * 0.66,
        h * 0.36,
        w * 0.77,
        h * 0.20,
        points[2].dx,
        points[2].dy,
      );

    final metric = growthPath.computeMetrics().first;
    final currentLength = metric.length * progress;

    final animatedPath = metric.extractPath(0, currentLength);

    final glowPaint = Paint()
      ..color = orange.withOpacity(0.25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 13
      ..strokeCap = StrokeCap.round
      ..maskFilter = const MaskFilter.blur(
        BlurStyle.normal,
        10,
      );

    canvas.drawPath(animatedPath, glowPaint);

    final linePaint = Paint()
      ..shader = LinearGradient(
        colors: [
          orange.withOpacity(0.5),
          orange,
          const Color(0xFFFFA05F),
        ],
      ).createShader(Rect.fromLTWH(0, 0, w, h))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round;

    canvas.drawPath(animatedPath, linePaint);

    if (progress > 0) {
      final tangent = metric.getTangentForOffset(
        currentLength.clamp(0.0, metric.length),
      );

      if (tangent != null) {
        final endpointGlow = Paint()
          ..color = orange.withOpacity(0.35)
          ..maskFilter = const MaskFilter.blur(
            BlurStyle.normal,
            13,
          );

        canvas.drawCircle(
          tangent.position,
          12,
          endpointGlow,
        );

        canvas.drawCircle(
          tangent.position,
          4,
          Paint()..color = orange,
        );
      }
    }

    final labels = [
      'IDEAS',
      'INNOVATION',
      'IMPACT',
    ];

    for (int i = 0; i < points.length; i++) {
      final point = points[i];

      final visibility = ((progress * 3) - i).clamp(0.0, 1.0);

      if (visibility <= 0) continue;

      final guidePaint = Paint()
        ..color = orange.withOpacity(0.35 * visibility)
        ..strokeWidth = 1;

      canvas.drawLine(
        point,
        Offset(point.dx, point.dy + 31),
        guidePaint,
      );

      final markerGlow = Paint()
        ..color = orange.withOpacity(0.3 * visibility)
        ..maskFilter = const MaskFilter.blur(
          BlurStyle.normal,
          12,
        );

      canvas.drawCircle(point, 13, markerGlow);

      canvas.drawCircle(
        point,
        6,
        Paint()..color = orange.withOpacity(visibility),
      );

      canvas.drawCircle(
        point,
        2,
        Paint()..color = Colors.white,
      );

      final textPainter = TextPainter(
        text: TextSpan(
          text: labels[i],
          style: TextStyle(
            color: const Color(0xFF192C45).withOpacity(visibility),
            fontSize: w < 400 ? 9 : 11,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.1,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      textPainter.paint(
        canvas,
        Offset(
          point.dx - textPainter.width / 2,
          point.dy + 39,
        ),
      );
    }

    final heading = TextPainter(
      text: const TextSpan(
        text: 'OUR GROWTH PHILOSOPHY',
        style: TextStyle(
          color: Color(0xFF263C56),
          fontSize: 11,
          fontWeight: FontWeight.w800,
          letterSpacing: 2,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    heading.paint(canvas, const Offset(5, 8));

    final caption = TextPainter(
      text: const TextSpan(
        text: 'From ideas to meaningful impact',
        style: TextStyle(
          color: Color(0xFF68788B),
          fontSize: 11,
          fontWeight: FontWeight.w500,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    caption.paint(
      canvas,
      Offset(5, h - 13),
    );
  }

  @override
  bool shouldRepaint(
    covariant _PhilosophyGraphPainter oldDelegate,
  ) {
    return oldDelegate.progress != progress ||
        oldDelegate.waveProgress != waveProgress;
  }
}

// =====================================================
// OUR PROMISE - PIXEL REVEAL IMAGE
// =====================================================

class PixelRevealImage extends StatefulWidget {
  final String assetPath;
  final double height;

  const PixelRevealImage({
    super.key,
    required this.assetPath,
    this.height = 370,
  });

  @override
  State<PixelRevealImage> createState() =>
      _PixelRevealImageState();
}

class _PixelRevealImageState extends State<PixelRevealImage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  final GlobalKey _imageKey = GlobalKey();

  ScrollPosition? _scrollPosition;
  bool _started = false;

  static const int rows = 8;
  static const int columns = 12;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final newPosition = Scrollable.maybeOf(context)?.position;

    if (_scrollPosition != newPosition) {
      _scrollPosition?.removeListener(_checkVisibility);
      _scrollPosition = newPosition;
      _scrollPosition?.addListener(_checkVisibility);
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkVisibility();
    });
  }

  void _checkVisibility() {
    if (!mounted || _started) return;

    final renderObject =
        _imageKey.currentContext?.findRenderObject();

    if (renderObject is! RenderBox || !renderObject.hasSize) {
      return;
    }

    final top = renderObject.localToGlobal(Offset.zero).dy;
    final bottom = top + renderObject.size.height;
    final screenHeight = MediaQuery.of(context).size.height;

    final isVisible =
        top < screenHeight * 0.85 &&
        bottom > screenHeight * 0.15;

    if (isVisible) {
      _started = true;
      _controller.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: SizedBox(
        key: _imageKey,
        height: widget.height,
        width: double.infinity,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final height = constraints.maxHeight;

            final tileWidth = width / columns;
            final tileHeight = height / rows;

            return AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                final progress = _controller.value;

                if (progress >= 1) {
                  return Image.asset(
                    widget.assetPath,
                    width: width,
                    height: height,
                    fit: BoxFit.cover,
                  );
                }

                return Container(
                  color: const Color(0xFF101C36),
                  child: Stack(
                    clipBehavior: Clip.hardEdge,
                    children: [
                      for (int row = 0; row < rows; row++)
                        for (int col = 0; col < columns; col++)
                          _buildPixel(
                            row: row,
                            col: col,
                            width: width,
                            height: height,
                            tileWidth: tileWidth,
                            tileHeight: tileHeight,
                            progress: progress,
                          ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildPixel({
    required int row,
    required int col,
    required double width,
    required double height,
    required double tileWidth,
    required double tileHeight,
    required double progress,
  }) {
    final index = row * columns + col;
    final totalTiles = rows * columns;

    final order = ((index * 37) % totalTiles) / totalTiles;

    final start = order * 0.70;
    const duration = 0.30;

    final rawProgress =
        ((progress - start) / duration).clamp(0.0, 1.0);

    final tileProgress = Curves.easeOutBack.transform(
      rawProgress,
    );

    final opacity = Curves.easeOutCubic.transform(
      rawProgress,
    );

    final random = math.Random(index * 19 + 7);

    final angle = random.nextDouble() * math.pi * 2;
    final distance = 100 + random.nextDouble() * 150;

    final offsetX = math.cos(angle) * distance;
    final offsetY = math.sin(angle) * distance;

    final currentOffset = Offset(
      offsetX * (1 - tileProgress),
      offsetY * (1 - tileProgress),
    );

    final glow = math.sin(rawProgress * math.pi);

    return Positioned(
      left: col * tileWidth,
      top: row * tileHeight,
      width: tileWidth,
      height: tileHeight,
      child: Opacity(
        opacity: opacity,
        child: ClipRect(
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              Positioned(
                left: -col * tileWidth,
                top: -row * tileHeight,
                child: Transform.translate(
                  offset: currentOffset,
                  child: Image.asset(
                    widget.assetPath,
                    width: width,
                    height: height,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              if (glow > 0.01)
                Positioned.fill(
                  child: CustomPaint(
                    painter: PixelTilePainter(
                      opacity: glow,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _scrollPosition?.removeListener(_checkVisibility);
    _controller.dispose();
    super.dispose();
  }
}

// =====================================================
// ORANGE GLOW ON ASSEMBLING PIXELS
// =====================================================

class PixelTilePainter extends CustomPainter {
  final double opacity;

  PixelTilePainter({
    required this.opacity,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;

    final glowPaint = Paint()
      ..color = const Color(0xFFD97745).withOpacity(
        opacity * 0.35,
      )
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..maskFilter = const MaskFilter.blur(
        BlurStyle.normal,
        4,
      );

    canvas.drawRect(
      rect.deflate(1.5),
      glowPaint,
    );

    final borderPaint = Paint()
      ..color = const Color(0xFFFFA16F).withOpacity(
        opacity * 0.85,
      )
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    canvas.drawRect(
      rect.deflate(1),
      borderPaint,
    );
  }

  @override
  bool shouldRepaint(
    covariant PixelTilePainter oldDelegate,
  ) {
    return oldDelegate.opacity != opacity;
  }
}

// =====================================================
// INTERACTIVE HOW WE WORK - CIRCULAR WORKFLOW
// =====================================================

class InteractiveWorkflowSection extends StatefulWidget {
  const InteractiveWorkflowSection({super.key});

  @override
  State<InteractiveWorkflowSection> createState() =>
      _InteractiveWorkflowSectionState();
}

class _InteractiveWorkflowSectionState
    extends State<InteractiveWorkflowSection>
    with TickerProviderStateMixin {
  static const Color navy = Color(0xFF101C36);
  static const Color orange = Color(0xFFD97745);

  late final AnimationController _lineController;
  late final AnimationController _pulseController;

  int selectedIndex = 0;

  final List<Map<String, dynamic>> steps = [
    {
      'number': '01',
      'title': 'Discovery',
      'subtitle': 'Understand',
      'description':
          'We begin by understanding your business, goals, challenges and audience. Every successful project starts with the right questions.',
      'icon': Icons.search_rounded,
    },
    {
      'number': '02',
      'title': 'Strategy',
      'subtitle': 'Plan',
      'description':
          'We turn ideas into a clear roadmap, defining the right direction, technologies and creative approach for your project.',
      'icon': Icons.lightbulb_outline_rounded,
    },
    {
      'number': '03',
      'title': 'Development',
      'subtitle': 'Create',
      'description':
          'Our team transforms the strategy into a powerful digital solution through thoughtful design, development and testing.',
      'icon': Icons.code_rounded,
    },
    {
      'number': '04',
      'title': 'Delivery',
      'subtitle': 'Launch',
      'description':
          'We deliver, launch and refine the final solution, making sure it is ready to create meaningful results for your business.',
      'icon': Icons.rocket_launch_rounded,
    },
  ];

  @override
  void initState() {
    super.initState();

    _lineController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _lineController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFFF7F8FC),
      padding: const EdgeInsets.symmetric(
        horizontal: 22,
        vertical: 95,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 25,
                    height: 2,
                    child: ColoredBox(color: orange),
                  ),
                  SizedBox(width: 10),
                  Text(
                    'HOW WE WORK',
                    style: TextStyle(
                      color: orange,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 2,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              const Text(
                'From Vision to Reality',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: navy,
                  fontSize: 36,
                  fontWeight: FontWeight.w900,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 15),
              const Text(
                'A thoughtful process. A powerful outcome. '
                'Every step brings your vision closer to reality.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF596276),
                  fontSize: 15,
                  height: 1.8,
                ),
              ),
              const SizedBox(height: 55),
              LayoutBuilder(
                builder: (context, constraints) {
                  final isMobile = constraints.maxWidth < 650;

                  return isMobile
                      ? _mobileLayout()
                      : _desktopLayout();
                },
              ),
              const SizedBox(height: 35),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 350),
                transitionBuilder: (child, animation) {
                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, 0.12),
                        end: Offset.zero,
                      ).animate(animation),
                      child: child,
                    ),
                  );
                },
                child: _detailPanel(
                  key: ValueKey(selectedIndex),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --------------------------------------------------
  // DESKTOP CIRCULAR LAYOUT
  // --------------------------------------------------

  Widget _desktopLayout() {
    return SizedBox(
      height: 440,
      width: double.infinity,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final center = Offset(
            constraints.maxWidth / 2,
            210,
          );

          final positions = [
            Offset(center.dx, 65),
            Offset(center.dx + 250, 210),
            Offset(center.dx, 355),
            Offset(center.dx - 250, 210),
          ];

          return AnimatedBuilder(
            animation: Listenable.merge([
              _lineController,
              _pulseController,
            ]),
            builder: (context, child) {
              return Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned.fill(
                    child: CustomPaint(
                      painter: WorkflowConnectorPainter(
                        positions: positions,
                        progress: _lineController.value,
                      ),
                    ),
                  ),

                  // Center branding
                  Positioned(
                    left: center.dx - 76,
                    top: center.dy - 76,
                    child: AnimatedBuilder(
                      animation: _pulseController,
                      builder: (context, child) {
                        final scale =
                            1 + _pulseController.value * 0.035;

                        return Transform.scale(
                          scale: scale,
                          child: Container(
                            height: 152,
                            width: 152,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: navy,
                              border: Border.all(
                                color: orange.withOpacity(0.75),
                                width: 2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: orange.withOpacity(0.16),
                                  blurRadius: 28,
                                  spreadRadius: 5,
                                ),
                              ],
                            ),
                            child: const Column(
                              mainAxisAlignment:
                                  MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.bolt_rounded,
                                  color: orange,
                                  size: 35,
                                ),
                                SizedBox(height: 5),
                                Text(
                                  'BITSTORM',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 13,
                                    letterSpacing: 1.5,
                                  ),
                                ),
                                SizedBox(height: 5),
                                Text(
                                  'OUR PROCESS',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 8,
                                    letterSpacing: 1.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  for (int i = 0; i < steps.length; i++)
                    Positioned(
                      left: positions[i].dx - 65,
                      top: positions[i].dy - 65,
                      child: _workflowNode(i),
                    ),
                ],
              );
            },
          );
        },
      ),
    );
  }

  // --------------------------------------------------
  // MOBILE LAYOUT
  // --------------------------------------------------

  Widget _mobileLayout() {
    return Column(
      children: [
        for (int i = 0; i < steps.length; i++) ...[
          _workflowNode(i),
          if (i != steps.length - 1)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 30,
                color: orange.withOpacity(0.7),
              ),
            ),
        ],
      ],
    );
  }

  // --------------------------------------------------
  // ALL FOUR CIRCLES - SAME NAVY & ORANGE THEME
  // --------------------------------------------------

  Widget _workflowNode(int index) {
    final step = steps[index];
    final isSelected = selectedIndex == index;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) {
        setState(() {
          selectedIndex = index;
        });
      },
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedIndex = index;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeOutCubic,
          height: 130,
          width: 130,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: navy,
            border: Border.all(
              color: orange,
              width: isSelected ? 3 : 1.8,
            ),
            boxShadow: [
              BoxShadow(
                color: orange.withOpacity(
                  isSelected ? 0.30 : 0.13,
                ),
                blurRadius: isSelected ? 32 : 18,
                spreadRadius: isSelected ? 5 : 2,
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                step['number'],
                style: const TextStyle(
                  color: orange,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 7),
              Icon(
                step['icon'],
                size: 28,
                color: orange,
              ),
              const SizedBox(height: 8),
              Text(
                step['title'],
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                step['subtitle'].toUpperCase(),
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 8,
                  letterSpacing: 1,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --------------------------------------------------
  // SELECTED STEP DETAILS
  // --------------------------------------------------

  Widget _detailPanel({Key? key}) {
    final step = steps[selectedIndex];

    return Container(
      key: key,
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 650),
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFE7EAF0),
        ),
        boxShadow: [
          BoxShadow(
            color: navy.withOpacity(0.05),
            blurRadius: 25,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 55,
            width: 55,
            decoration: BoxDecoration(
              color: orange.withOpacity(0.12),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(
              step['icon'],
              color: orange,
              size: 27,
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'STEP ${step['number']}',
                  style: const TextStyle(
                    color: orange,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  step['title'],
                  style: const TextStyle(
                    color: navy,
                    fontSize: 21,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  step['description'],
                  style: const TextStyle(
                    color: Color(0xFF596276),
                    fontSize: 13,
                    height: 1.8,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================
// ANIMATED CONNECTING LINES
// =====================================================

class WorkflowConnectorPainter extends CustomPainter {
  final List<Offset> positions;
  final double progress;

  static const Color orange = Color(0xFFD97745);
  static const Color navy = Color(0xFF101C36);

  WorkflowConnectorPainter({
    required this.positions,
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (positions.length < 4) return;

    final center = Offset(
      size.width / 2,
      210,
    );

    final pairs = [
      [positions[0], positions[1]],
      [positions[1], positions[2]],
      [positions[2], positions[3]],
      [positions[3], positions[0]],
    ];

    final basePaint = Paint()
      ..color = navy.withOpacity(0.13)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final animatedPaint = Paint()
      ..color = orange
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    for (final pair in pairs) {
      final path = Path()
        ..moveTo(pair[0].dx, pair[0].dy)
        ..lineTo(pair[1].dx, pair[1].dy);

      canvas.drawPath(path, basePaint);

      final metric = path.computeMetrics().first;
      final start = metric.length * progress;
      final end = (start + 55).clamp(0.0, metric.length);

      if (end > start) {
        canvas.drawPath(
          metric.extractPath(start, end),
          animatedPaint,
        );
      }
    }

    // Center connecting ring
    final ringPaint = Paint()
      ..color = orange.withOpacity(0.18)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3;

    canvas.drawCircle(
      center,
      93,
      ringPaint,
    );

    // Moving glowing point on the circular route
    final angle = progress * math.pi * 2;

    final dotPosition = Offset(
      center.dx + 93 * math.cos(angle),
      center.dy + 93 * math.sin(angle),
    );

    final glowPaint = Paint()
      ..color = orange.withOpacity(0.35)
      ..maskFilter = const MaskFilter.blur(
        BlurStyle.normal,
        10,
      );

    canvas.drawCircle(
      dotPosition,
      9,
      glowPaint,
    );

    canvas.drawCircle(
      dotPosition,
      4,
      Paint()..color = orange,
    );
  }

  @override
  bool shouldRepaint(
    covariant WorkflowConnectorPainter oldDelegate,
  ) {
    return oldDelegate.progress != progress ||
        oldDelegate.positions != positions;
  }
}