
import 'package:flutter/material.dart';

import '../widgets/navbar.dart';
import '../widgets/footer.dart';
import '../pages/portfolio_page.dart';
import '../pages/services_page.dart';
import '../pages/community_values_page.dart';
import '../pages/blog_page.dart';
import '../pages/contact_page.dart';

class CareerPage extends StatelessWidget {
  const CareerPage({super.key});

  static const Color navy = Color(0xFF101C36);
  static const Color orange = Color(0xFFD97745);
  static const Color lightBg = Color(0xFFF4F6FA);
  static const Color muted = Color(0xFF727B8D);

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
              const CareerHeroSection(),
              const CareerIntroductionSection(),
              const CareerGallerySection(),
              const WhyJoinSection(),
              const CareerCTASection(),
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
        Navigator.popUntil(context, (route) => route.isFirst);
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

// ======================================================
// CAREER HERO SECTION
// ======================================================


class CareerHeroSection extends StatefulWidget {
  const CareerHeroSection({super.key});

  @override
  State<CareerHeroSection> createState() =>
      _CareerHeroSectionState();
}

class _CareerHeroSectionState extends State<CareerHeroSection>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late AnimationController _backgroundController;

  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  static const Color navy = Color(0xFF101C36);
  static const Color orange = Color(0xFFD97745);

  @override
  void initState() {
    super.initState();

    // Text animation
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );

   _slideAnimation = Tween<Offset>(
  begin: const Offset(0, 0.45),
  end: Offset.zero,
).animate(
  CurvedAnimation(
    parent: _controller,
    curve: Curves.easeOutCubic,
  ),
);

    _controller.forward();

    // Background cinematic animation
    _backgroundController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 18),
    );

    _backgroundController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    _backgroundController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final mobile = constraints.maxWidth < 750;

        return SizedBox(
          width: double.infinity,
          height: mobile ? 650 : 740,
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Animated background image
              Positioned.fill(
                child: ClipRect(
                  child: AnimatedBuilder(
                    animation: _backgroundController,
                    builder: (context, child) {
                      final progress =
                          Curves.easeInOut.transform(
                        _backgroundController.value,
                      );

                      final scale = 1.0 + (0.13 * progress);

                      final horizontalMove =
                          -25.0 * progress;

                      return Transform.scale(
                        scale: scale,
                        alignment: Alignment.center,
                        child: Transform.translate(
                          offset: Offset(horizontalMove, 0),
                          child: child,
                        ),
                      );
                    },
                    child: Image.asset(
                      'assets/images/career-hero.jpg',
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                      alignment: Alignment.center,
                      filterQuality: FilterQuality.high,
                    ),
                  ),
                ),
              ),

              // Dark overlay
              Container(
                color: navy.withOpacity(0.65),
              ),

              // Gradient overlay
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      navy.withOpacity(0.94),
                      navy.withOpacity(0.65),
                      navy.withOpacity(0.28),
                    ],
                  ),
                ),
              ),

              // Decorative circle 1
              Positioned(
                right: -100,
                top: -120,
                child: Container(
                  width: 420,
                  height: 420,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white.withOpacity(0.08),
                      width: 1.5,
                    ),
                  ),
                ),
              ),

              // Decorative circle 2
              Positioned(
                right: -40,
                bottom: -170,
                child: Container(
                  width: 420,
                  height: 420,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: orange.withOpacity(0.16),
                      width: 1.5,
                    ),
                  ),
                ),
              ),

              // Hero content
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: 1200,
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: mobile ? 25 : 45,
                      vertical: 70,
                    ),
                    child: SlideTransition(
                      position: _slideAnimation,
                      child: FadeTransition(
                        opacity: _fadeAnimation,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 32,
                                  height: 3,
                                  decoration: BoxDecoration(
                                    color: orange,
                                    borderRadius:
                                        BorderRadius.circular(5),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                const Text(
                                  'CAREERS AT BITSTORM',
                                  style: TextStyle(
                                    color: orange,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w900,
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
                                  fontSize: mobile ? 43 : 68,
                                  height: 1.12,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: -2,
                                ),
                                children: const [
                                  TextSpan(
                                    text: 'Start your career\n',
                                  ),
                                  TextSpan(
                                    text: 'at Bitstorm ',
                                  ),
                                  TextSpan(
                                    text: 'here.',
                                    style: TextStyle(
                                      color: orange,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 25),

                            SizedBox(
                              width: 650,
                              child: Text(
                                'Build your future with a team that '
                                'believes in creativity, innovation '
                                'and meaningful collaboration. '
                                'Your next opportunity starts here.',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.82),
                                  fontSize: mobile ? 15 : 17,
                                  height: 1.9,
                                ),
                              ),
                            ),

                            const SizedBox(height: 38),

                            ElevatedButton(
                              onPressed: () {
                                Scrollable.ensureVisible(
                                  context,
                                  duration: const Duration(
                                    milliseconds: 800,
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: orange,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 30,
                                  vertical: 21,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(5),
                                ),
                                elevation: 0,
                              ),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'EXPLORE CAREERS',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: 1.2,
                                    ),
                                  ),
                                  SizedBox(width: 12),
                                  Icon(
                                    Icons.arrow_downward_rounded,
                                    size: 17,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // Bottom right text
              Positioned(
                right: mobile ? 20 : 55,
                bottom: 35,
                child: Text(
                  'FUTURE  •  COMMUNITY  •  HONOR',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.65),
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 2,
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

// ======================================================
// CAREER INTRODUCTION SECTION
// ======================================================


class CareerIntroductionSection extends StatefulWidget {
  const CareerIntroductionSection({super.key});

  @override
  State<CareerIntroductionSection> createState() =>
      _CareerIntroductionSectionState();
}

class _CareerIntroductionSectionState
    extends State<CareerIntroductionSection> {
  bool _isImageHovered = false;

  static const Color navy = Color(0xFF101C36);
  static const Color orange = Color(0xFFD97745);

  static const List<String> values = [
    'Future',
    'Community',
    'Honor',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 100,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final mobile = constraints.maxWidth < 800;

              final textContent = Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CareerSectionLabel(
                    text: 'YOUR NEXT CHAPTER',
                  ),

                  const SizedBox(height: 22),

                  Text(
                    'A career built around possibilities.',
                    style: TextStyle(
                      color: navy,
                      fontSize: mobile ? 33 : 43,
                      height: 1.2,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -1.3,
                    ),
                  ),

                  const SizedBox(height: 22),

                  const Text(
                    'We ask questions and try to look at everything '
                    'from every angle. Our passion lies in making '
                    'everything a universal human value, to broaden '
                    'the horizons of possibility.',
                    style: TextStyle(
                      color: Color(0xFF727B8D),
                      fontSize: 16,
                      height: 1.9,
                    ),
                  ),

                  const SizedBox(height: 32),

                  Wrap(
                    spacing: 10,
                    runSpacing: 12,
                    children: values.map((value) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF3EC),
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: orange.withOpacity(0.25),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.check_circle_rounded,
                              size: 16,
                              color: orange,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              value,
                              style: const TextStyle(
                                color: navy,
                                fontWeight: FontWeight.w800,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ],
              );

              final image = MouseRegion(
                onEnter: (_) {
                  setState(() {
                    _isImageHovered = true;
                  });
                },
                onExit: (_) {
                  setState(() {
                    _isImageHovered = false;
                  });
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: SizedBox(
                    width: double.infinity,
                    height: mobile ? 300 : 430,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        AnimatedScale(
                          scale: _isImageHovered ? 1.12 : 1.0,
                          duration: const Duration(
                            milliseconds: 650,
                          ),
                          curve: Curves.easeOutCubic,
                          child: Image.asset(
                            'assets/images/career-projects.jpg',
                            width: double.infinity,
                            height: double.infinity,
                            fit: BoxFit.cover,
                            filterQuality: FilterQuality.high,
                          ),
                        ),

                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                navy.withOpacity(0.75),
                              ],
                            ),
                          ),
                        ),

                        const Positioned(
                          left: 25,
                          right: 25,
                          bottom: 25,
                          child: Text(
                            'Great ideas grow together.',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 23,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );

              if (mobile) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    textContent,
                    const SizedBox(height: 45),
                    image,
                  ],
                );
              }

              return Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    flex: 5,
                    child: textContent,
                  ),
                  const SizedBox(width: 65),
                  Expanded(
                    flex: 5,
                    child: image,
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

// ======================================================
// CAREER IMAGE GALLERY
// ======================================================


class CareerGallerySection extends StatefulWidget {
  const CareerGallerySection({super.key});

  @override
  State<CareerGallerySection> createState() =>
      _CareerGallerySectionState();
}

class _CareerGallerySectionState extends State<CareerGallerySection>
    with SingleTickerProviderStateMixin {
  static const Color navy = Color(0xFF101C36);

  late AnimationController _focusController;

  static const List<CareerGalleryItem> galleryItems = [
    CareerGalleryItem(
      image: 'assets/images/web.jpg',
      title: 'Work Together',
      subtitle: 'Ideas become stronger when we work together.',
    ),
    CareerGalleryItem(
      image: 'assets/images/service-web-photo.png',
      title: 'Share Ideas',
      subtitle: 'Different perspectives create new possibilities.',
    ),
    CareerGalleryItem(
      image: 'assets/images/service-it-photo.jpg',
      title: 'Build Something Great',
      subtitle: 'Turn your ideas into meaningful experiences.',
    ),
    CareerGalleryItem(
      image: 'assets/images/service-game-photo.png',
      title: 'Grow Together',
      subtitle: 'Learn, explore and grow with our team.',
    ),
  ];

  @override
  void initState() {
    super.initState();

    _focusController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();
  }

  @override
  void dispose() {
    _focusController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFFF4F6FA),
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
              const CareerSectionLabel(
                text: 'LIFE AT BITSTORM',
              ),

              const SizedBox(height: 20),

              LayoutBuilder(
                builder: (context, constraints) {
                  final mobile = constraints.maxWidth < 650;

                  return Text(
                    'Unlock your potential with us.',
                    style: TextStyle(
                      color: navy,
                      fontSize: mobile ? 32 : 43,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -1.3,
                    ),
                  );
                },
              ),

              const SizedBox(height: 16),

              const SizedBox(
                width: 650,
                child: Text(
                  'What sets us apart is what brings us together – '
                  'a shared passion for solving business challenges '
                  'through strategy, design, and engineering. We are '
                  'the sum total of our team, their unique perspectives, '
                  'capabilities, and our ability to collaborate from '
                  'ideation to deployment.',
                  style: TextStyle(
                    color: Color(0xFF727B8D),
                    fontSize: 15,
                    height: 1.9,
                  ),
                ),
              ),

              const SizedBox(height: 42),

              LayoutBuilder(
                builder: (context, constraints) {
                  final width = constraints.maxWidth;

                  final columns = width < 600
                      ? 1
                      : width < 950
                          ? 2
                          : 4;

                  const spacing = 18.0;

                  final cardWidth =
                      (width - spacing * (columns - 1)) /
                          columns;

                  return AnimatedBuilder(
                    animation: _focusController,
                    builder: (context, child) {
                      final activeIndex =
                          (_focusController.value * galleryItems.length)
                              .floor()
                              .clamp(0, galleryItems.length - 1);

                      return Wrap(
                        spacing: spacing,
                        runSpacing: spacing,
                        children: List.generate(
                          galleryItems.length,
                          (index) {
                            return SizedBox(
                              width: cardWidth,
                              height: width < 600 ? 370 : 390,
                              child: CareerGalleryCard(
                                item: galleryItems[index],
                                isActive: activeIndex == index,
                              ),
                            );
                          },
                        ),
                      );
                    },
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

class CareerGalleryItem {
  final String image;
  final String title;
  final String subtitle;

  const CareerGalleryItem({
    required this.image,
    required this.title,
    required this.subtitle,
  });
}

class CareerGalleryCard extends StatefulWidget {
  final CareerGalleryItem item;
  final bool isActive;

  const CareerGalleryCard({
    super.key,
    required this.item,
    this.isActive = false,
  });

  @override
  State<CareerGalleryCard> createState() =>
      _CareerGalleryCardState();
}

class _CareerGalleryCardState extends State<CareerGalleryCard> {
  bool hovered = false;

  @override
  Widget build(BuildContext context) {
    final focused = hovered || widget.isActive;

    return MouseRegion(
      onEnter: (_) => setState(() => hovered = true),
      onExit: (_) => setState(() => hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 750),
        curve: Curves.easeInOutCubic,
        transform: Matrix4.translationValues(
          0,
          focused ? -10 : 0,
          0,
        ),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(
                focused ? 0.20 : 0.08,
              ),
              blurRadius: focused ? 30 : 15,
              offset: Offset(0, focused ? 16 : 7),
            ),
          ],
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            AnimatedScale(
              scale: focused ? 1.10 : 1.0,
              duration: const Duration(milliseconds: 850),
              curve: Curves.easeInOutCubic,
              child: Image.asset(
                widget.item.image,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
                filterQuality: FilterQuality.high,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: const Color(0xFF172541),
                    child: const Icon(
                      Icons.image_outlined,
                      size: 55,
                      color: Colors.white70,
                    ),
                  );
                },
              ),
            ),

            AnimatedContainer(
              duration: const Duration(milliseconds: 750),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    const Color(0xFF101C36).withOpacity(
                      focused ? 0.96 : 0.85,
                    ),
                  ],
                ),
              ),
            ),

            Positioned(
              left: 20,
              right: 20,
              bottom: 22,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.item.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.w900,
                    ),
                  ),

                  const SizedBox(height: 9),

                  Text(
                    widget.item.subtitle,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.78),
                      fontSize: 12,
                      height: 1.6,
                    ),
                  ),

                  const SizedBox(height: 14),

                  AnimatedContainer(
                    duration: const Duration(milliseconds: 500),
                    width: focused ? 55 : 32,
                    height: 3,
                    decoration: BoxDecoration(
                      color: const Color(0xFFD97745),
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ======================================================
// WHY JOIN BITSTORM SECTION
// ======================================================

class WhyJoinSection extends StatelessWidget {
  const WhyJoinSection({super.key});

  static const Color navy = Color(0xFF101C36);
  static const Color orange = Color(0xFFD97745);

  static const List<CareerValueItem> values = [
    CareerValueItem(
      number: '01',
      title: 'Innovation',
      description:
          'We thrive on fresh ideas, driving us to pioneer '
          'solutions that redefine norms and position us as '
          'a trailblazing team.',
      icon: Icons.lightbulb_outline_rounded,
    ),
    CareerValueItem(
      number: '02',
      title: 'Collaboration',
      description:
          'Diverse viewpoints unite in seamless collaboration, '
          'nurturing a rich ecosystem of creativity and excellence.',
      icon: Icons.groups_2_outlined,
    ),
    CareerValueItem(
      number: '03',
      title: 'Empathy',
      description:
          'Our empathetic approach enables us to understand '
          'user needs deeply, creating experiences that resonate.',
      icon: Icons.favorite_border_rounded,
    ),
    CareerValueItem(
      number: '04',
      title: 'Excellence',
      description:
          'We strive to craft extraordinary work that showcases '
          'our team’s dedication, creativity and competence.',
      icon: Icons.workspace_premium_outlined,
    ),
    CareerValueItem(
      number: '05',
      title: 'Adaptability',
      description:
          'We thrive amidst change, navigate challenges and '
          'continue growing as a resilient and agile team.',
      icon: Icons.sync_alt_rounded,
    ),
    CareerValueItem(
      number: '06',
      title: 'Accountability',
      description:
          'Taking ownership builds trust and strengthens our '
          'reputation as a reliable and accomplished team.',
      icon: Icons.verified_user_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(
            'assets/images/contact-office.webp',
          ),
          fit: BoxFit.cover,
          alignment: Alignment.center,
        ),
      ),
      child: Container(
        width: double.infinity,
        color: const Color(0x99101C36),
        padding: const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 100,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CareerSectionLabel(
                  text: 'OUR CULTURE',
                  light: true,
                ),

                const SizedBox(height: 22),

                LayoutBuilder(
                  builder: (context, constraints) {
                    final mobile = constraints.maxWidth < 650;

                    return Text(
                      'Why you should join our team.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: mobile ? 33 : 45,
                        height: 1.2,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -1.5,
                      ),
                    );
                  },
                ),

                const SizedBox(height: 18),

                const SizedBox(
                  width: 700,
                  child: Text(
                    'We bet on brands that shift categories and add '
                    'value to people’s lives; and on people who are '
                    'motivated to shape what comes next.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                      height: 1.9,
                    ),
                  ),
                ),

                const SizedBox(height: 55),

                LayoutBuilder(
                  builder: (context, constraints) {
                    final width = constraints.maxWidth;

                    final columns = width < 600
                        ? 1
                        : width < 950
                            ? 2
                            : 3;

                    const spacing = 20.0;

                    final cardWidth =
                        (width - spacing * (columns - 1)) /
                            columns;

                    return Wrap(
                      spacing: spacing,
                      runSpacing: spacing,
                      children: values.map((item) {
                        return SizedBox(
                          width: cardWidth,
                          child: CareerValueCard(item: item),
                        );
                      }).toList(),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CareerValueItem {
  final String number;
  final String title;
  final String description;
  final IconData icon;

  const CareerValueItem({
    required this.number,
    required this.title,
    required this.description,
    required this.icon,
  });
}

class CareerValueCard extends StatefulWidget {
  final CareerValueItem item;

  const CareerValueCard({
    super.key,
    required this.item,
  });

  @override
  State<CareerValueCard> createState() =>
      _CareerValueCardState();
}

class _CareerValueCardState extends State<CareerValueCard> {
  bool hovered = false;

  static const Color orange = Color(0xFFD97745);

  @override
  Widget build(BuildContext context) {
    final item = widget.item;

    return MouseRegion(
      onEnter: (_) => setState(() => hovered = true),
      onExit: (_) => setState(() => hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(
          0,
          hovered ? -7 : 0,
          0,
        ),
        padding: const EdgeInsets.all(27),
        decoration: BoxDecoration(
          color: hovered
              ? const Color(0xFF253653)
              : const Color(0xFF192943),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: hovered
                ? orange
                : Colors.white.withOpacity(0.09),
            width: hovered ? 1.5 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(
                hovered ? 0.20 : 0.08,
              ),
              blurRadius: hovered ? 25 : 12,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 350),
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                    color: orange.withOpacity(
                      hovered ? 0.22 : 0.12,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    item.icon,
                    color: orange,
                    size: 27,
                  ),
                ),

                Text(
                  item.number,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.28),
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 26),

            Text(
              item.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 21,
                fontWeight: FontWeight.w900,
              ),
            ),

            const SizedBox(height: 13),

            Text(
              item.description,
              style: TextStyle(
                color: Colors.white.withOpacity(0.65),
                fontSize: 13,
                height: 1.8,
              ),
            ),

            const SizedBox(height: 25),

            AnimatedContainer(
              duration: const Duration(milliseconds: 350),
              width: hovered ? 65 : 35,
              height: 3,
              decoration: BoxDecoration(
                color: orange,
                borderRadius: BorderRadius.circular(5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ======================================================
// CAREER CTA SECTION
// ======================================================



class CareerCTASection extends StatelessWidget {
  const CareerCTASection({super.key});

  static const Color navy = Color(0xFF101C36);
  static const Color orange = Color(0xFFD97745);
  static const Color lightBg = Color(0xFFF4F6FA);
  static const Color textColor = Color(0xFF727B8D);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: lightBg,
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 65,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final mobile = constraints.maxWidth < 600;
          final tablet =
              constraints.maxWidth >= 600 &&
              constraints.maxWidth < 900;

          return Container(
            width: double.infinity,
            margin: EdgeInsets.symmetric(
              horizontal: mobile ? 0 : 22,
              vertical: mobile ? 0 : 20,
            ),
            padding: EdgeInsets.symmetric(
              horizontal: mobile ? 18 : tablet ? 35 : 65,
              vertical: mobile ? 45 : 65,
            ),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFFFFFFFF),
                  Color(0xFFFFF5EF),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: orange.withOpacity(0.18),
              ),
              boxShadow: [
                BoxShadow(
                  color: navy.withOpacity(0.05),
                  blurRadius: 25,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Center(
              child: Column(
                children: [
                  const Text(
                    'YOUR FUTURE STARTS HERE',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: orange,
                      fontSize: 12,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 2,
                    ),
                  ),

                  const SizedBox(height: 20),

                  ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 750,
                    ),
                    child: Text(
                      'Get started now.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: navy,
                        fontSize: mobile ? 27 : tablet ? 31 : 35,
                        height: 1.2,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 650,
                    ),
                    child: const Text(
                      'If you would like to work with us or '
                      'just want to get in touch, we’d love '
                      'to hear from you!',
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
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Please contact Bitstorm Solutions '
                            'to discuss career opportunities.',
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: orange,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: EdgeInsets.symmetric(
                        horizontal: mobile ? 24 : 35,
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
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1,
                          ),
                        ),
                        SizedBox(width: 12),
                        Icon(
                          Icons.arrow_forward_rounded,
                          size: 17,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// ======================================================
// REUSABLE SECTION LABEL
// ======================================================

class CareerSectionLabel extends StatelessWidget {
  final String text;
  final bool light;

  const CareerSectionLabel({
    super.key,
    required this.text,
    this.light = false,
  });

  @override
  Widget build(BuildContext context) {
    const Color orange = Color(0xFFD97745);

    return Row(
      children: [
        Container(
          width: 30,
          height: 3,
          decoration: BoxDecoration(
            color: orange,
            borderRadius: BorderRadius.circular(5),
          ),
        ),

        const SizedBox(width: 12),

        Text(
          text,
          style: const TextStyle(
            color: orange,
            fontSize: 11,
            fontWeight: FontWeight.w900,
            letterSpacing: 2.2,
          ),
        ),
      ],
    );
  }
}
