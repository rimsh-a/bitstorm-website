import 'dart:math' as math;
import 'package:flutter/material.dart';

import '../widgets/navbar.dart';
import '../widgets/footer.dart';
import '../pages/landing_page.dart';
import '../pages/portfolio_page.dart';
import '../pages/services_page.dart';
import '../pages/career_page.dart';
import '../pages/blog_page.dart';
import '../pages/contact_page.dart';
final GlobalKey _teamPathKey = GlobalKey();

class CommunityPage extends StatefulWidget {
  const CommunityPage({super.key});

  @override
  State<CommunityPage> createState() => _CommunityPageState();
}

class _CommunityPageState extends State<CommunityPage>
    with TickerProviderStateMixin {
  static const Color navy = Color(0xFF101C36);
  static const Color orange = Color(0xFFD97745);
  static const Color lightBg = Color(0xFFF7F8FC);
  static const Color textColor = Color(0xFF596276);

  late final AnimationController _loaderController;
  late final Animation<double> _loaderAnimation;

  int _loaderPercent = 0;
  bool _showPage = false;
  bool _joiningAnimationStarted = false;

  @override
  void initState() {
    super.initState();

    _loaderController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    );

    _loaderAnimation = CurvedAnimation(
      parent: _loaderController,
      curve: Curves.easeInOutCubic,
    );

    _loaderAnimation.addListener(() {
      if (!mounted) return;

      setState(() {
        _loaderPercent =
            (_loaderAnimation.value * 100).round().clamp(0, 100);
      });
    });

    _loaderController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Future.delayed(const Duration(milliseconds: 350), () {
          if (!mounted) return;

          setState(() {
            _showPage = true;
          });

          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              _checkJoiningVisibility();
            }
          });
        });
      }
    });

    _loaderController.forward();
  }

  void _checkJoiningVisibility() {
    if (_joiningAnimationStarted || !_showPage) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _joiningAnimationStarted || !_showPage) return;

      final targetContext = _teamPathKey.currentContext;
      if (targetContext == null) return;

      final renderObject = targetContext.findRenderObject();

      if (renderObject is! RenderBox || !renderObject.hasSize) {
        return;
      }

      final position = renderObject.localToGlobal(Offset.zero);
      final screenHeight = MediaQuery.of(context).size.height;

      if (position.dy < screenHeight * 0.85 &&
          position.dy + renderObject.size.height > 0) {
        setState(() {
          _joiningAnimationStarted = true;
        });
      }
    });
  }

  @override
  void dispose() {
    _loaderController.dispose();
    super.dispose();
  }

  // =====================================================
  // NAVIGATION
  // =====================================================

  void _handleNavigation(BuildContext context, String page) {
    switch (page) {
      case 'Home':
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => LandingPage()),
        );
        break;

      case 'WHO WE ARE':
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => WhoWeArePage()),
        );
        break;

      case 'WHAT WE DO':
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const WhatWeDoPage()),
        );
        break;

      case 'Community & Values':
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
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$page page is coming soon.'),
            behavior: SnackBarBehavior.floating,
          ),
        );
    }
  }

  void _scrollToTeamPath() {
    final targetContext = _teamPathKey.currentContext;

    if (targetContext != null) {
      Scrollable.ensureVisible(
        targetContext,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOutCubic,
        alignment: 0.08,
      );
    }
  }

  // =====================================================
  // MAIN BUILD
  // =====================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: navy,
      body: Stack(
        fit: StackFit.expand,
        children: [
          IgnorePointer(
            ignoring: !_showPage,
            child: AnimatedOpacity(
              opacity: _showPage ? 1 : 0,
              duration: const Duration(milliseconds: 1000),
              curve: Curves.easeOutCubic,
              child: _showPage
                  ? SelectionArea(
                      child: NotificationListener<ScrollNotification>(
                        onNotification: (notification) {
                          _checkJoiningVisibility();
                          return false;
                        },
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              NavBar(
                                onNavigate: (page) {
                                  _handleNavigation(context, page);
                                },
                              ),
                              _heroSection(),
                              const _MovingMarquee(),
                              _ScrollReveal(
                                child: _teamSection(),
                                delay: const Duration(milliseconds: 150),
                              ),
                              _ScrollReveal(
                                child: _valuesSection(),
                                delay: const Duration(milliseconds: 250),
                              ),
                              _ScrollReveal(
                                child: _joiningSection(),
                                delay: const Duration(milliseconds: 350),
                              ),
                              _ScrollReveal(
                                child: _cultureSection(),
                                delay: const Duration(milliseconds: 450),
                              ),
                              _ScrollReveal(
                                child: _contactSection(),
                                delay: const Duration(milliseconds: 550),
                              ),
                              const FooterSection(),
                            ],
                          ),
                        ),
                      ),
                    )
                  : const SizedBox.expand(),
            ),
          ),
          IgnorePointer(
            ignoring: _showPage,
            child: AnimatedOpacity(
              opacity: _showPage ? 0 : 1,
              duration: const Duration(milliseconds: 850),
              curve: Curves.easeInOutCubic,
              child: _LoadingScreen(
                percentage: _loaderPercent,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // =====================================================
  // HERO SECTION
  // =====================================================

  Widget _heroSection() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF101C36),
            Color(0xFF172746),
            Color(0xFF101C36),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: 30,
            right: -80,
            child: IgnorePointer(
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      orange.withOpacity(0.17),
                      orange.withOpacity(0.05),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 50,
            left: -100,
            child: IgnorePointer(
              child: Container(
                width: 280,
                height: 280,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFF526B9C).withOpacity(0.16),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),
          LayoutBuilder(
            builder: (context, constraints) {
              final mobile = constraints.maxWidth < 800;

              return Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: mobile ? 22 : 70,
                  vertical: mobile ? 48 : 65,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1250),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _heroHeading(mobile),
                        SizedBox(height: mobile ? 35 : 45),
                        _heroCollage(mobile),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // =====================================================
  // HERO HEADING
  // =====================================================

  Widget _heroHeading(bool mobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SequenceReveal(
          delay: 0,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 3,
                width: 32,
                decoration: BoxDecoration(
                  color: orange,
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'COMMUNITY & VALUES',
                style: TextStyle(
                  color: orange,
                  fontSize: 12,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2.3,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 23),
        LayoutBuilder(
          builder: (context, constraints) {
            if (mobile) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _heroTitle(true),
                  const SizedBox(height: 20),
                  _SequenceReveal(
                    delay: 850,
                    child: _heroDescription(true),
                  ),
                ],
              );
            }

            return Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  flex: 6,
                  child: _heroTitle(false),
                ),
                const SizedBox(width: 65),
                Expanded(
                  flex: 4,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: _SequenceReveal(
                      delay: 850,
                      child: _heroDescription(false),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 27),
        _SequenceReveal(
          delay: 1100,
          child: ElevatedButton(
            onPressed: _scrollToTeamPath,
            style: ElevatedButton.styleFrom(
              backgroundColor: orange,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(
                horizontal: 25,
                vertical: 18,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'JOIN OUR TEAM',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1,
                  ),
                ),
                SizedBox(width: 13),
                Icon(Icons.arrow_forward_rounded, size: 17),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _heroTitle(bool mobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _AnimatedHeroLine(
          text: 'Work together',
          delay: 150,
          fontSize: 65,
          mobileFontSize: 43,
        ),
        const SizedBox(height: 2),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const _AnimatedHeroLine(
              text: 'for ',
              delay: 350,
              fontSize: 65,
              mobileFontSize: 43,
            ),
            _AnimatedHeroLine(
              text: 'success.',
              delay: 550,
              fontSize: 65,
              mobileFontSize: 43,
              color: orange,
            ),
          ],
        ),
      ],
    );
  }

  Widget _heroDescription(bool mobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Collaboration drives success. At Bitstorm Solutions, we foster innovation and teamwork, empowering our teams to excel and deliver cutting-edge solutions in the tech industry.',
          style: TextStyle(
            color: Color(0xFFD5DAE5),
            fontSize: 15,
            height: 1.9,
          ),
        ),
        const SizedBox(height: 20),
        const Wrap(
          spacing: 18,
          runSpacing: 12,
          children: [
            _HeroPoint(label: 'Teamwork'),
            _HeroPoint(label: 'Innovation'),
            _HeroPoint(label: 'Creativity'),
          ],
        ),
      ],
    );
  }

  // =====================================================
  // HERO IMAGE COLLAGE
  // =====================================================

  Widget _heroCollage(bool mobile) {
    if (mobile) {
      return Column(
        children: [
          _SequenceReveal(
            delay: 1350,
            child: SizedBox(
              height: 255,
              width: double.infinity,
              child: _CommunityImage(
                imagePath: 'assets/images/community-hero.png',
                radius: 16,
              ),
            ),
          ),
          const SizedBox(height: 13),
          Row(
            children: [
              Expanded(
                child: _SequenceReveal(
                  delay: 1550,
                  child: SizedBox(
                    height: 155,
                    child: _CommunityImage(
                      imagePath: 'assets/images/community-anniversary.jpg',
                      radius: 13,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: _SequenceReveal(
                  delay: 1750,
                  child: SizedBox(
                    height: 155,
                    child: _CommunityImage(
                      imagePath: 'assets/images/community-table-tennis.png',
                      radius: 13,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 17),
          _SequenceReveal(
            delay: 1900,
            child: _heroTeamBadge(),
          ),
        ],
      );
    }

    return SizedBox(
      height: 490,
      width: double.infinity,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 5,
            child: _SequenceReveal(
              delay: 1350,
              child: Padding(
                padding: const EdgeInsets.only(
                  right: 12,
                  bottom: 45,
                ),
                child: _CommunityImage(
                  imagePath: 'assets/images/community-anniversary.jpg',
                  radius: 17,
                ),
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.only(
                left: 5,
                right: 7,
                top: 45,
                bottom: 5,
              ),
              child: Column(
                children: [
                  Expanded(
                    flex: 6,
                    child: _SequenceReveal(
                      delay: 1550,
                      child: _CommunityImage(
                        imagePath: 'assets/images/community-hero.png',
                        radius: 15,
                      ),
                    ),
                  ),
                  const SizedBox(height: 13),
                  Expanded(
                    flex: 4,
                    child: _SequenceReveal(
                      delay: 1750,
                      child: _CommunityImage(
                        imagePath: 'assets/images/community-table-tennis.png',
                        radius: 15,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: _SequenceReveal(
              delay: 1950,
              child: Padding(
                padding: const EdgeInsets.only(
                  left: 7,
                  top: 5,
                  bottom: 65,
                ),
                child: _CommunityImage(
                  imagePath: 'assets/images/community-travel.png',
                  radius: 15,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _heroTeamBadge() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 19,
        vertical: 15,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF1C2C4A),
        borderRadius: BorderRadius.circular(11),
        border: Border.all(
          color: Colors.white.withOpacity(0.12),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: const Row(
        children: [
          Icon(
            Icons.groups_rounded,
            color: orange,
            size: 29,
          ),
          SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'One talented team',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w900,
                ),
              ),
              SizedBox(height: 3),
              Text(
                'Growing together',
                style: TextStyle(
                  color: Color(0xFFD5DAE5),
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // =====================================================
  // TALENTED TEAM SECTION
  // =====================================================

  Widget _teamSection() {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 90,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final mobile = constraints.maxWidth < 750;

              return mobile
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _teamImage(),
                        const SizedBox(height: 35),
                        _teamContent(),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: 10,
                          child: _teamImage(),
                        ),
                        const SizedBox(width: 75),
                        Expanded(
                          flex: 9,
                          child: _teamContent(),
                        ),
                      ],
                    );
            },
          ),
        ),
      ),
    );
  }

  Widget _teamImage() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: SizedBox(
            height: 390,
            width: double.infinity,
            child: Image.asset(
              'assets/images/community-team.png',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return _imageFallback();
              },
            ),
          ),
        ),
        Positioned(
          right: -12,
          bottom: 25,
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 22,
              vertical: 18,
            ),
            decoration: BoxDecoration(
              color: orange,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: orange.withOpacity(0.22),
                  blurRadius: 22,
                  offset: const Offset(0, 9),
                ),
              ],
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '25+',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Text(
                  'Talented team members',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _teamContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionEyebrow(label: 'TALENTED TEAM'),
        const SizedBox(height: 18),
        const Text(
          'A team built on collaboration.',
          style: TextStyle(
            color: navy,
            fontSize: 39,
            height: 1.17,
            fontWeight: FontWeight.w900,
            letterSpacing: -1.2,
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Our team brings together talented people who work side by side, share ideas, and create meaningful solutions for our clients.',
          style: TextStyle(
            color: textColor,
            fontSize: 15,
            height: 1.9,
          ),
        ),
        const SizedBox(height: 25),
        const _TeamFeature(
          icon: Icons.lightbulb_outline_rounded,
          title: 'Innovation through ideas',
          description: 'We encourage fresh thinking and creative solutions.',
        ),
        const SizedBox(height: 18),
        const _TeamFeature(
          icon: Icons.handshake_outlined,
          title: 'Stronger together',
          description: 'Teamwork helps us learn, grow, and achieve more.',
        ),
      ],
    );
  }

  // =====================================================
  // VALUES SECTION - NAVY BACKGROUND
  // =====================================================

  Widget _valuesSection() {
    final values = [
      _ValueItem(
        number: '01',
        icon: Icons.groups_2_outlined,
        title: 'Collaboration',
        description: 'We believe teamwork and shared ideas drive success.',
      ),
      _ValueItem(
        number: '02',
        icon: Icons.lightbulb_outline_rounded,
        title: 'Innovation',
        description: 'We foster innovation to deliver cutting-edge solutions.',
      ),
      _ValueItem(
        number: '03',
        icon: Icons.palette_outlined,
        title: 'Creativity',
        description: 'We celebrate creativity and new ways of thinking.',
      ),
      _ValueItem(
        number: '04',
        icon: Icons.trending_up_rounded,
        title: 'Growth',
        description: 'We empower our people and teams to excel together.',
      ),
    ];

    return Container(
      width: double.infinity,
      color: navy,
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
              const _SectionEyebrow(label: 'WHAT BRINGS US TOGETHER'),
              const SizedBox(height: 18),
              const Text(
                'The values behind our work.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 42,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1.4,
                ),
              ),
              const SizedBox(height: 15),
              const SizedBox(
                width: 650,
                child: Text(
                  'A positive team culture built around collaboration, innovation, creativity, and shared success.',
                  style: TextStyle(
                    color: Color(0xFFD5DAE5),
                    fontSize: 15,
                    height: 1.8,
                  ),
                ),
              ),
              const SizedBox(height: 55),
              LayoutBuilder(
                builder: (context, constraints) {
                  final count = constraints.maxWidth < 600
                      ? 1
                      : constraints.maxWidth < 950
                          ? 2
                          : 4;

                  const gap = 18.0;
                  final cardWidth =
                      (constraints.maxWidth - gap * (count - 1)) / count;

                  return Wrap(
                    spacing: gap,
                    runSpacing: gap,
                    children: List.generate(values.length, (index) {
                      return SizedBox(
                        width: cardWidth,
                        child: _ScrollReveal(
                          delay: Duration(milliseconds: 150 * index),
                          child: _ValueCard(item: values[index]),
                        ),
                      );
                    }),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // =====================================================
  // JOINING PROCESS - STAIRCASE LAYOUT
  // =====================================================

  Widget _joiningSection() {
    const steps = [
      _JoinStep(
        number: '01',
        title: 'Submit Application',
        icon: Icons.description_outlined,
      ),
      _JoinStep(
        number: '02',
        title: 'Personal Interview',
        icon: Icons.people_outline_rounded,
      ),
      _JoinStep(
        number: '03',
        title: 'Expert Evaluation',
        icon: Icons.fact_check_outlined,
      ),
      _JoinStep(
        number: '04',
        title: 'Seamless Onboarding',
        icon: Icons.rocket_launch_outlined,
      ),
    ];

    return Container(
      key: _teamPathKey,
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 95,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _SectionEyebrow(label: 'YOUR PATH TO JOIN BITSTORM'),
              const SizedBox(height: 18),
              const Text(
                'Your journey starts here.',
                style: TextStyle(
                  color: navy,
                  fontSize: 42,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1.3,
                ),
              ),
              const SizedBox(height: 15),
              const SizedBox(
                width: 650,
                child: Text(
                  'A simple journey built to help talented people take their next step with our team.',
                  style: TextStyle(
                    color: textColor,
                    fontSize: 15,
                    height: 1.8,
                  ),
                ),
              ),
              const SizedBox(height: 48),
              _StaircaseJoinSteps(
                steps: steps,
                startAnimation: _joiningAnimationStarted,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // =====================================================
  // CULTURE AND LIFESTYLE GALLERY
  // =====================================================

  Widget _cultureSection() {
    final gallery = [
      _CulturePhoto(
        image: 'assets/images/community-hero.png',
        title: 'Team moments and friendly competition',
      ),
      _CulturePhoto(
        image: 'assets/images/community-hero.png',
        title: 'Sharing moments beyond work',
      ),
      _CulturePhoto(
        image: 'assets/images/community-hero.png',
        title: 'Learning and sharing ideas',
      ),
      _CulturePhoto(
        image: 'assets/images/community-table-tennis.png',
        title: 'Fun and relaxation together',
      ),
      _CulturePhoto(
        image: 'assets/images/community-hero.png',
        title: 'Celebrating achievements',
      ),
    ];

    return Container(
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
              const _SectionEyebrow(label: 'LIFE AT BITSTORM'),
              const SizedBox(height: 18),
              const Text(
                'Culture & Lifestyle',
                style: TextStyle(
                  color: navy,
                  fontSize: 44,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1.4,
                ),
              ),
              const SizedBox(height: 15),
              const SizedBox(
                width: 700,
                child: Text(
                  'Experience a vibrant work culture that celebrates creativity, collaboration, and milestones through unforgettable moments.',
                  style: TextStyle(
                    color: textColor,
                    fontSize: 15,
                    height: 1.9,
                  ),
                ),
              ),
              const SizedBox(height: 38),
              LayoutBuilder(
                builder: (context, constraints) {
                  final mobile = constraints.maxWidth < 650;
                  final columns = mobile ? 1 : 2;
                  const gap = 20.0;
                  final itemWidth =
                      (constraints.maxWidth - gap * (columns - 1)) / columns;

                  return Wrap(
                    spacing: gap,
                    runSpacing: gap,
                    children: List.generate(gallery.length, (index) {
                      return SizedBox(
                        width: itemWidth,
                        height: mobile ? 300 : 330,
                        child: _CultureStaggerReveal(
                          index: index,
                          child: _CultureGalleryCard(
                            photo: gallery[index],
                          ),
                        ),
                      );
                    }),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // =====================================================
  // CONTACT SECTION - LIGHT BACKGROUND
  // =====================================================

  Widget _contactSection() {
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
              constraints.maxWidth >= 600 && constraints.maxWidth < 900;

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
                    'BE PART OF OUR JOURNEY',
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
                    constraints: const BoxConstraints(maxWidth: 750),
                    child: Text(
                      'Grow with a team that moves forward together.',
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
                    constraints: const BoxConstraints(maxWidth: 650),
                    child: const Text(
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
                    onPressed: _scrollToTeamPath,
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
                          'JOIN OUR TEAM',
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1,
                          ),
                        ),
                        SizedBox(width: 12),
                        Icon(Icons.arrow_forward_rounded, size: 17),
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

  Widget _imageFallback() {
    return Container(
      color: const Color(0xFFE8ECF3),
      alignment: Alignment.center,
      child: const Icon(
        Icons.photo_outlined,
        color: Color(0xFF101C36),
        size: 45,
      ),
    );
  }
}

// =====================================================
// FULL SCREEN LOADING ANIMATION
// =====================================================

class _LoadingScreen extends StatelessWidget {
  final int percentage;

  const _LoadingScreen({required this.percentage});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: const Color(0xFF101C36),
      child: Stack(
        children: [
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              height: 350,
              width: 350,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFFD97745).withOpacity(0.18),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -150,
            left: -130,
            child: Container(
              height: 350,
              width: 350,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFF526B9C).withOpacity(0.15),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 600),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'BITSTORM',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 7,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'COMMUNITY & VALUES',
                      style: TextStyle(
                        color: Color(0xFFD97745),
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 3,
                      ),
                    ),
                    const SizedBox(height: 55),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '$percentage',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 85,
                            height: 1,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -5,
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.only(
                            bottom: 10,
                            left: 5,
                          ),
                          child: Text(
                            '%',
                            style: TextStyle(
                              color: Color(0xFFD97745),
                              fontSize: 30,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: SizedBox(
                        height: 4,
                        child: LinearProgressIndicator(
                          value: percentage / 100,
                          backgroundColor: Colors.white.withOpacity(0.12),
                          valueColor:
                              const AlwaysStoppedAnimation<Color>(
                            Color(0xFFD97745),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Flexible(
                          child: Text(
                            'CREATING SOMETHING TOGETHER',
                            style: TextStyle(
                              color: Color(0xFFADB8CA),
                              fontSize: 9,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.5,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          percentage == 100 ? 'READY' : 'LOADING',
                          style: const TextStyle(
                            color: Color(0xFFD97745),
                            fontSize: 10,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          const Positioned(
            bottom: 30,
            left: 0,
            right: 0,
            child: Text(
              'TEAMWORK  •  INNOVATION  •  CREATIVITY',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF65738D),
                fontSize: 9,
                letterSpacing: 2,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================
// SEQUENTIAL REVEAL ANIMATION
// =====================================================

class _SequenceReveal extends StatefulWidget {
  final Widget child;
  final int delay;

  const _SequenceReveal({
    required this.child,
    this.delay = 0,
  });

  @override
  State<_SequenceReveal> createState() => _SequenceRevealState();
}

class _SequenceRevealState extends State<_SequenceReveal>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 950),
    );

    _opacity = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );

    _slide = Tween<Offset>(
      begin: const Offset(0, 0.22),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutCubic,
      ),
    );

    _scale = Tween<double>(
      begin: 0.94,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutCubic,
      ),
    );

    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) {
        _controller.forward();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(
        position: _slide,
        child: ScaleTransition(
          scale: _scale,
          child: widget.child,
        ),
      ),
    );
  }
}

// =====================================================
// CONTINUOUS MOVING MARQUEE
// =====================================================

class _MovingMarquee extends StatefulWidget {
  const _MovingMarquee();

  @override
  State<_MovingMarquee> createState() => _MovingMarqueeState();
}

class _MovingMarqueeState extends State<_MovingMarquee>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  static const String phrase =
      'TEAMWORK     ✳     INNOVATION     ✳     CREATIVITY     ✳     GROWTH     ✳     ';

  static const TextStyle textStyle = TextStyle(
    color: Colors.white,
    fontSize: 17,
    fontWeight: FontWeight.w900,
    letterSpacing: 2,
  );

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 18),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 75,
      color: const Color(0xFFD97745),
      child: ClipRect(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final textPainter = TextPainter(
              text: const TextSpan(
                text: phrase,
                style: textStyle,
              ),
              textDirection: TextDirection.ltr,
            )..layout();

            final itemWidth = textPainter.width;

            return AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Stack(
                  clipBehavior: Clip.hardEdge,
                  children: [
                    Positioned(
                      left: -(itemWidth * _controller.value),
                      top: 0,
                      bottom: 0,
                      child: SizedBox(
                        width: itemWidth * 4,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: List.generate(
                            4,
                            (index) => SizedBox(
                              width: itemWidth,
                              child: const Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  phrase,
                                  style: textStyle,
                                  maxLines: 1,
                                  softWrap: false,
                                ),
                              ),
                            ),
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
  }
}

// =====================================================
// SECTION EYEBROW
// =====================================================

class _SectionEyebrow extends StatelessWidget {
  final String label;

  const _SectionEyebrow({required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 25,
          height: 3,
          decoration: BoxDecoration(
            color: const Color(0xFFD97745),
            borderRadius: BorderRadius.circular(5),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFFD97745),
            fontSize: 11,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.8,
          ),
        ),
      ],
    );
  }
}

// =====================================================
// HERO POINT
// =====================================================

class _HeroPoint extends StatelessWidget {
  final String label;

  const _HeroPoint({required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(
          Icons.check_circle_rounded,
          color: Color(0xFFD97745),
          size: 16,
        ),
        const SizedBox(width: 7),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

// =====================================================
// ANIMATED HERO LINE
// =====================================================

class _AnimatedHeroLine extends StatelessWidget {
  final String text;
  final int delay;
  final double fontSize;
  final double mobileFontSize;
  final Color color;

  const _AnimatedHeroLine({
    required this.text,
    required this.delay,
    required this.fontSize,
    required this.mobileFontSize,
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    final mobile = MediaQuery.of(context).size.width < 800;

    return _SequenceReveal(
      delay: delay,
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: mobile ? mobileFontSize : fontSize,
          fontWeight: FontWeight.w900,
          height: 1.08,
          letterSpacing: -2,
        ),
      ),
    );
  }
}

// =====================================================
// TEAM FEATURE
// =====================================================

class _TeamFeature extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _TeamFeature({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 45,
          height: 45,
          decoration: BoxDecoration(
            color: const Color(0xFFFFF0E8),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            color: const Color(0xFFD97745),
            size: 23,
          ),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Color(0xFF101C36),
                  fontSize: 15,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                description,
                style: const TextStyle(
                  color: Color(0xFF596276),
                  fontSize: 13,
                  height: 1.6,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// =====================================================
// SCROLL REVEAL
// =====================================================

class _ScrollReveal extends StatefulWidget {
  final Widget child;
  final Duration delay;

  const _ScrollReveal({
    required this.child,
    this.delay = Duration.zero,
  });

  @override
  State<_ScrollReveal> createState() => _ScrollRevealState();
}

class _ScrollRevealState extends State<_ScrollReveal>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _fade = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );

    _slide = Tween<Offset>(
      begin: const Offset(0, 0.12),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutCubic,
      ),
    );

    Future.delayed(widget.delay, () {
      if (mounted) {
        _controller.forward();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(
        position: _slide,
        child: widget.child,
      ),
    );
  }
}

// =====================================================
// VALUE ITEM MODEL
// =====================================================

class _ValueItem {
  final String number;
  final IconData icon;
  final String title;
  final String description;

  const _ValueItem({
    required this.number,
    required this.icon,
    required this.title,
    required this.description,
  });
}

// =====================================================
// VALUE CARD
// =====================================================

class _ValueCard extends StatefulWidget {
  final _ValueItem item;

  const _ValueCard({
    required this.item,
  });

  @override
  State<_ValueCard> createState() => _ValueCardState();
}

class _ValueCardState extends State<_ValueCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  bool hovered = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => hovered = true),
      onExit: (_) => setState(() => hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.all(25),
        transform: Matrix4.translationValues(
          0,
          hovered ? -8 : 0,
          0,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(17),
          border: Border.all(
            color: hovered
                ? const Color(0xFFD97745).withOpacity(0.5)
                : const Color(0xFFE8EAF0),
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF101C36).withOpacity(
                hovered ? 0.12 : 0.045,
              ),
              blurRadius: hovered ? 30 : 17,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    final wave =
                        math.sin(_controller.value * math.pi * 2);
                    final float = hovered ? 8.0 : 5.0;

                    return Transform.translate(
                      offset: Offset(0, wave * float),
                      child: child,
                    );
                  },
                  child: _ThreeDValueIcon(
                    icon: widget.item.icon,
                    hovered: hovered,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 5),
                  child: Text(
                    widget.item.number,
                    style: const TextStyle(
                      color: Color(0xFFD9DDE6),
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 27),
            Text(
              widget.item.title,
              style: const TextStyle(
                color: Color(0xFF101C36),
                fontSize: 19,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              widget.item.description,
              style: const TextStyle(
                color: Color(0xFF596276),
                fontSize: 13,
                height: 1.7,
              ),
            ),
            const SizedBox(height: 18),
            AnimatedContainer(
              duration: const Duration(milliseconds: 350),
              height: 3,
              width: hovered ? 55 : 30,
              decoration: BoxDecoration(
                color: const Color(0xFFD97745),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =====================================================
// FLAT 2D FLOATING VALUE ICON
// =====================================================

class _ThreeDValueIcon extends StatelessWidget {
  final IconData icon;
  final bool hovered;

  const _ThreeDValueIcon({
    required this.icon,
    required this.hovered,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
      width: 88,
      height: 88,
      transform: Matrix4.identity()
        ..scale(hovered ? 1.12 : 1.0),
      decoration: BoxDecoration(
        color: hovered
            ? const Color(0xFFD97745)
            : const Color(0xFFFFEEE5),
        borderRadius: BorderRadius.circular(23),
      ),
      alignment: Alignment.center,
      child: Icon(
        icon,
        size: 42,
        color: hovered
            ? Colors.white
            : const Color(0xFF172746),
      ),
    );
  }
}

// =====================================================
// JOINING PROCESS MODEL
// =====================================================

class _JoinStep {
  final String number;
  final String title;
  final IconData icon;

  const _JoinStep({
    required this.number,
    required this.title,
    required this.icon,
  });
}

// =====================================================
// STAIRCASE JOINING STEPS
// =====================================================

class _StaircaseJoinSteps extends StatelessWidget {
  final List<_JoinStep> steps;
  final bool startAnimation;

  const _StaircaseJoinSteps({
    required this.steps,
    required this.startAnimation,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 850) {
          return Column(
            children: List.generate(steps.length, (index) {
              return Padding(
                padding: EdgeInsets.only(
                  bottom: index == steps.length - 1 ? 0 : 16,
                ),
                child: _StaircaseStepReveal(
                  index: index,
                  start: startAnimation,
                  child: _JoinStepCard(step: steps[index]),
                ),
              );
            }),
          );
        }

        const horizontalGap = 22.0;
        const cardHeight = 145.0;
        const rise = 76.0;

        final cardWidth =
            (constraints.maxWidth - horizontalGap * 3) / 4;

        final stackHeight = cardHeight + rise * 3;

        return SizedBox(
          width: constraints.maxWidth,
          height: stackHeight,
          child: Stack(
            clipBehavior: Clip.none,
            children: List.generate(steps.length, (index) {
              final left = index * (cardWidth + horizontalGap);
              final top = (steps.length - 1 - index) * rise;

              return Positioned(
                left: left,
                top: top,
                width: cardWidth,
                height: cardHeight,
                child: _StaircaseStepReveal(
                  index: index,
                  start: startAnimation,
                  child: _JoinStepCard(step: steps[index]),
                ),
              );
            }),
          ),
        );
      },
    );
  }
}

// =====================================================
// STAIRCASE SEQUENTIAL ENTRANCE ANIMATION
// =====================================================

class _StaircaseStepReveal extends StatefulWidget {
  final Widget child;
  final int index;
  final bool start;

  const _StaircaseStepReveal({
    required this.child,
    required this.index,
    required this.start,
  });

  @override
  State<_StaircaseStepReveal> createState() =>
      _StaircaseStepRevealState();
}

class _StaircaseStepRevealState extends State<_StaircaseStepReveal>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<double> _scale;
  late final Animation<Offset> _slide;

  bool _animationScheduled = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );

    final curved = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    );

    _fade = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOut,
      ),
    );

    _scale = Tween<double>(
      begin: 0.85,
      end: 1,
    ).animate(curved);

    _slide = Tween<Offset>(
      begin: const Offset(0, 1.5),
      end: Offset.zero,
    ).animate(curved);

    if (widget.start) {
      _startAnimation();
    }
  }

  @override
  void didUpdateWidget(covariant _StaircaseStepReveal oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (!oldWidget.start && widget.start) {
      _startAnimation();
    }
  }

  void _startAnimation() {
    if (_animationScheduled) return;

    _animationScheduled = true;

    Future.delayed(
      Duration(milliseconds: widget.index * 550),
      () {
        if (mounted) {
          _controller.forward();
        }
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(
        position: _slide,
        child: ScaleTransition(
          scale: _scale,
          child: widget.child,
        ),
      ),
    );
  }
}

// =====================================================
// JOINING PROCESS CARD
// =====================================================

class _JoinStepCard extends StatefulWidget {
  final _JoinStep step;

  const _JoinStepCard({required this.step});

  @override
  State<_JoinStepCard> createState() => _JoinStepCardState();
}

class _JoinStepCardState extends State<_JoinStepCard> {
  bool hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => hovered = true),
      onExit: (_) => setState(() => hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.all(23),
        transform: Matrix4.translationValues(
          0,
          hovered ? -6 : 0,
          0,
        ),
        decoration: BoxDecoration(
          color: hovered
              ? const Color(0xFFFFF5EF)
              : const Color(0xFFF7F8FC),
          borderRadius: BorderRadius.circular(13),
          border: Border.all(
            color: hovered
                ? const Color(0xFFD97745).withOpacity(0.5)
                : const Color(0xFFE8EAF0),
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF101C36).withOpacity(
                hovered ? 0.10 : 0.025,
              ),
              blurRadius: hovered ? 22 : 12,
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
                Icon(
                  widget.step.icon,
                  color: const Color(0xFFD97745),
                  size: 29,
                ),
                Text(
                  widget.step.number,
                  style: const TextStyle(
                    color: Color(0xFFD9DDE6),
                    fontSize: 23,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            Text(
              widget.step.title,
              style: const TextStyle(
                color: Color(0xFF101C36),
                fontSize: 16,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =====================================================
// CULTURE PHOTO MODEL
// =====================================================

class _CulturePhoto {
  final String image;
  final String title;

  const _CulturePhoto({
    required this.image,
    required this.title,
  });
}

// =====================================================
// CULTURE GALLERY CARD WIDGET
// =====================================================

class _CultureGalleryCard extends StatefulWidget {
  final _CulturePhoto photo;

  const _CultureGalleryCard({
    required this.photo,
  });

  @override
  State<_CultureGalleryCard> createState() =>
      _CultureGalleryCardState();
}

// =====================================================
// CULTURE GALLERY CARD - IMAGE ZOOM + TITLE REVEAL
// =====================================================

class _CultureGalleryCardState extends State<_CultureGalleryCard> {
  static const Color navy = Color(0xFF101C36);
  static const Color orange = Color(0xFFD97745);

  bool hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => hovered = true),
      onExit: (_) => setState(() => hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(
          0,
          hovered ? -9 : 0,
          0,
        ),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: navy,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: navy.withOpacity(hovered ? 0.22 : 0.09),
              blurRadius: hovered ? 32 : 17,
              offset: Offset(0, hovered ? 15 : 8),
            ),
          ],
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            AnimatedScale(
              scale: hovered ? 1.12 : 1.0,
              duration: const Duration(milliseconds: 700),
              curve: Curves.easeOutCubic,
              child: Image.asset(
                widget.photo.image,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: const Color(0xFFE8ECF3),
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.photo_outlined,
                      color: navy,
                      size: 45,
                    ),
                  );
                },
              ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    navy.withOpacity(hovered ? 0.05 : 0.0),
                    navy.withOpacity(hovered ? 0.92 : 0.72),
                  ],
                  stops: const [0.15, 1],
                ),
              ),
            ),
            Positioned(
              top: 20,
              right: 20,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                height: 38,
                width: 38,
                decoration: BoxDecoration(
                  color: orange.withOpacity(hovered ? 1 : 0.85),
                  shape: BoxShape.circle,
                ),
                child: AnimatedRotation(
                  turns: hovered ? 0.125 : 0,
                  duration: const Duration(milliseconds: 400),
                  child: const Icon(
                    Icons.arrow_outward_rounded,
                    color: Colors.white,
                    size: 19,
                  ),
                ),
              ),
            ),
            Positioned(
              left: 23,
              right: 23,
              bottom: 23,
              child: AnimatedSlide(
                offset: hovered ? Offset.zero : const Offset(0, 0.18),
                duration: const Duration(milliseconds: 450),
                curve: Curves.easeOutCubic,
                child: AnimatedOpacity(
                  opacity: hovered ? 1 : 0.88,
                  duration: const Duration(milliseconds: 350),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 400),
                        height: 3,
                        width: hovered ? 52 : 30,
                        decoration: BoxDecoration(
                          color: orange,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      const SizedBox(height: 13),
                      Text(
                        widget.photo.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =====================================================
// CIRCULAR IMAGE REVEAL CLIPPER
// =====================================================

class _CircleRevealClipper extends CustomClipper<Path> {
  final double progress;

  const _CircleRevealClipper({
    required this.progress,
  });

  @override
  Path getClip(Size size) {
    final center = Offset(
      size.width / 2,
      size.height / 2,
    );

    final maxRadius = math.sqrt(
      size.width * size.width +
          size.height * size.height,
    );

    final radius = maxRadius * progress;

    return Path()
      ..addOval(
        Rect.fromCircle(
          center: center,
          radius: radius,
        ),
      );
  }

  @override
  bool shouldReclip(covariant _CircleRevealClipper oldClipper) {
    return oldClipper.progress != progress;
  }
}

// =====================================================
// COMMUNITY IMAGE WITH HOVER
// =====================================================

class _CommunityImage extends StatefulWidget {
  final String imagePath;
  final double radius;

  const _CommunityImage({
    required this.imagePath,
    this.radius = 14,
  });

  @override
  State<_CommunityImage> createState() => _CommunityImageState();
}

class _CommunityImageState extends State<_CommunityImage> {
  bool hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => hovered = true),
      onExit: (_) => setState(() => hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(
          0,
          hovered ? -6 : 0,
          0,
        ),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: const Color(0xFFE8ECF3),
          borderRadius: BorderRadius.circular(widget.radius),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF101C36).withOpacity(0.12),
              blurRadius: 20,
              offset: const Offset(0, 9),
            ),
          ],
        ),
        child: AnimatedScale(
          scale: hovered ? 1.07 : 1.0,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeOutCubic,
          child: SizedBox.expand(
            child: Image.asset(
              widget.imagePath,
              fit: BoxFit.cover,
              alignment: Alignment.center,
              errorBuilder: (context, error, stackTrace) {
                debugPrint('Failed image: ${widget.imagePath}');
                debugPrint('Image error: $error');

                return Container(
                  color: const Color(0xFFE8ECF3),
                  alignment: Alignment.center,
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    'Image could not load:\n${widget.imagePath}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Color(0xFF101C36),
                      fontSize: 11,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

// =====================================================
// CULTURE GALLERY - STAGGERED REVEAL
// =====================================================

class _CultureStaggerReveal extends StatefulWidget {
  final Widget child;
  final int index;

  const _CultureStaggerReveal({
    required this.child,
    required this.index,
  });

  @override
  State<_CultureStaggerReveal> createState() =>
      _CultureStaggerRevealState();
}

class _CultureStaggerRevealState
    extends State<_CultureStaggerReveal>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<double> _scale;
  late final Animation<Offset> _slide;

  ScrollPosition? _scrollPosition;

  bool _started = false;
  bool _scheduled = false;

  static const List<Offset> directions = [
    Offset(-0.35, 0.15),
    Offset(0.35, 0.20),
    Offset(0.0, 0.35),
    Offset(-0.25, 0.30),
    Offset(0.30, 0.25),
  ];

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );

    final curved = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );

    _fade = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(curved);

    _scale = Tween<double>(
      begin: 0.88,
      end: 1,
    ).animate(curved);

    final direction =
        directions[widget.index % directions.length];

    _slide = Tween<Offset>(
      begin: direction,
      end: Offset.zero,
    ).animate(curved);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final newPosition = Scrollable.maybeOf(context)?.position;

    if (_scrollPosition != newPosition) {
      _scrollPosition?.removeListener(_checkVisibility);

      _scrollPosition = newPosition;
      _scrollPosition?.addListener(_checkVisibility);

      WidgetsBinding.instance.addPostFrameCallback((_) {
        _checkVisibility();
      });
    }
  }

  void _checkVisibility() {
    if (!mounted || _started || _scheduled) return;

    final renderObject = context.findRenderObject();

    if (renderObject is! RenderBox || !renderObject.hasSize) {
      return;
    }

    final position = renderObject.localToGlobal(Offset.zero);
    final screenHeight = MediaQuery.of(context).size.height;

    final visible = position.dy < screenHeight * 0.88 &&
        position.dy + renderObject.size.height > screenHeight * 0.08;

    if (!visible) return;

    _scheduled = true;

    Future.delayed(
      Duration(milliseconds: widget.index * 190),
      () {
        if (!mounted) return;

        _started = true;
        _controller.forward();
      },
    );
  }

  @override
  void dispose() {
    _scrollPosition?.removeListener(_checkVisibility);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(
        position: _slide,
        child: ScaleTransition(
          scale: _scale,
          child: widget.child,
        ),
      ),
    );
  }
}