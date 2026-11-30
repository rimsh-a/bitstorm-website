
import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';

import '../widgets/navbar.dart';
import '../widgets/footer.dart';
import '../pages/landing_page.dart';
import '../pages/portfolio_page.dart';
import '../pages/services_page.dart';
import '../pages/career_page.dart';
import 'blog_detail.dart';
import '../pages/contact_page.dart';

class BlogPage extends StatefulWidget {
  const BlogPage({super.key});

  @override
  State<BlogPage> createState() => _BlogPageState();
}

class _BlogPageState extends State<BlogPage>
    with TickerProviderStateMixin {
  static const Color navy = Color(0xFF101C36);
  static const Color orange = Color(0xFFD97745);
  static const Color lightBg = Color(0xFFF7F8FC);
  static const Color textColor = Color(0xFF596276);

  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocus = FocusNode();

  String _searchQuery = '';
  int _placeholderIndex = 0;
  Timer? _placeholderTimer;

  final List<String> _searchHints = [
    'Search articles...',
    'Explore AI & Technology...',
    'Discover Design Insights...',
    'Find Development Tips...',
    'Search Creative Ideas...',
  ];

  late final AnimationController _heroController;
  late final AnimationController _particleController;

  late final Animation<double> _heroFade;
  late final Animation<Offset> _heroSlide;
  late final Animation<double> _heroZoom;

  final List<_BlogArticle> featuredArticles = const [
    _BlogArticle(
      date: 'July 24, 2025',
      title:
          'Why “Smart” AI Isn’t Always Useful, But Practical AI Always Wins',
      category: 'ARTIFICIAL INTELLIGENCE',
      imageUrl: 'assets/images/blog-feature-ai.png',
      icon: Icons.psychology_outlined,
      colors: [Color(0xFF172746), Color(0xFF304C78)],
    ),
    _BlogArticle(
      date: 'July 29, 2025',
      title: 'Beyond the Build: How Bitstorm Creates with Purpose',
      category: 'OUR APPROACH',
      imageUrl: 'assets/images/blog-feature-purpose.png',
      icon: Icons.lightbulb_outline_rounded,
      colors: [Color(0xFF25334D), Color(0xFF536B91)],
    ),
    _BlogArticle(
      date: 'August 1, 2025',
      title: 'Behind Every Smooth Experience Is Brutal Simplicity',
      category: 'DESIGN & EXPERIENCE',
      imageUrl: 'assets/images/blog-feature-ux.png',
      icon: Icons.auto_awesome_outlined,
      colors: [Color(0xFF263A50), Color(0xFF607C91)],
    ),
  ];

  final List<_LatestBlog> latestArticles = const [
    _LatestBlog(
      title:
          'Who Is a Creative Director? A Complete Guide to the Vision Behind Creativity',
      imageUrl: 'assets/images/blog-purpose-hero.png',
      icon: Icons.palette_outlined,
    ),
    _LatestBlog(
      title:
          'How to Become a QA Engineer: A Comprehensive Guide for Aspiring Professionals',
      imageUrl: 'assets/images/blog-qa-engineer.png',
      icon: Icons.bug_report_outlined,
    ),
    _LatestBlog(
      title:
          'Software Engineer vs Software Developer: Understanding the Difference',
      imageUrl: 'assets/images/blog-software-engineer.png',
      icon: Icons.computer_outlined,
    ),
    _LatestBlog(
      title: 'Avoid These 5 Design Software Errors',
      imageUrl: 'assets/images/blog-feature-ux.png',
      icon: Icons.design_services_outlined,
    ),
    _LatestBlog(
      title: 'The Evolution of 3D Gaming Spaces',
      imageUrl: 'assets/images/blog-3d-gaming.png',
      icon: Icons.videogame_asset_outlined,
    ),
    _LatestBlog(
      title: 'Accelerate Your WordPress Site Instantly!',
      imageUrl: 'assets/images/blog-wordpress-speed.png',
      icon: Icons.speed_rounded,
    ),
  ];

  List<_BlogArticle> get filteredFeatured {
    if (_searchQuery.isEmpty) return featuredArticles;

    return featuredArticles.where((article) {
      return article.title.toLowerCase().contains(_searchQuery) ||
          article.category.toLowerCase().contains(_searchQuery);
    }).toList();
  }

  List<_LatestBlog> get filteredLatest {
    if (_searchQuery.isEmpty) return latestArticles;

    return latestArticles.where((article) {
      return article.title.toLowerCase().contains(_searchQuery);
    }).toList();
  }

  @override
  void initState() {
    super.initState();

    _heroController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );

    _particleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 32),
    )..repeat();

    _heroFade = CurvedAnimation(
      parent: _heroController,
      curve: Curves.easeOut,
    );

    _heroSlide = Tween<Offset>(
      begin: const Offset(0, 0.12),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _heroController,
        curve: Curves.easeOutCubic,
      ),
    );

    _heroZoom = Tween<double>(
      begin: 1.10,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _heroController,
        curve: Curves.easeOutCubic,
      ),
    );

    _heroController.forward();

    _searchFocus.addListener(() {
      if (mounted) setState(() {});
    });

    _placeholderTimer = Timer.periodic(
      const Duration(milliseconds: 2600),
      (timer) {
        if (!mounted ||
            _searchFocus.hasFocus ||
            _searchQuery.isNotEmpty) {
          return;
        }

        setState(() {
          _placeholderIndex =
              (_placeholderIndex + 1) % _searchHints.length;
        });
      },
    );

    _searchController.addListener(() {
      if (!mounted) return;

      setState(() {
        _searchQuery =
            _searchController.text.trim().toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    _placeholderTimer?.cancel();
    _heroController.dispose();
    _particleController.dispose();
    _searchController.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  void _openBlogDetail({
    required String title,
    required String category,
    required String imageUrl,
    String? date,
  }) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BlogDetailPage(
          title: title,
          category: category,
          imageUrl: imageUrl,
          date: date,
        ),
      ),
    );
  }

  void _handleNavigation(BuildContext context, String page) {
    switch (page) {
      case 'Home':
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => LandingPage()),
        );
        break;

      case 'WHO WE ARE':
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => WhoWeArePage()),
        );
        break;

      case 'WHAT WE DO':
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const WhatWeDoPage(),
          ),
        );
        break;

      case 'Career':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const CareerPage(),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            NavBar(
              onNavigate: (page) {
                _handleNavigation(context, page);
              },
            ),
            _heroSection(),
            _featuredSection(),
            _latestInsightsSection(),
            _contactSection(context),
            const FooterSection(),
          ],
        ),
      ),
    );
  }

  // HERO SECTION

  Widget _heroSection() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final mobile = constraints.maxWidth < 750;

        return SizedBox(
          width: double.infinity,
          height: mobile ? 620 : 500,
          child: Stack(
            fit: StackFit.expand,
            children: [
              AnimatedBuilder(
                animation: _heroZoom,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _heroZoom.value,
                    child: child,
                  );
                },
                child: Image.asset(
                  'assets/images/blog_hero.png',
                  fit: BoxFit.cover,
                  alignment:
                      mobile ? Alignment.centerRight : Alignment.center,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(color: navy);
                  },
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      navy.withOpacity(0.96),
                      navy.withOpacity(0.88),
                      navy.withOpacity(0.12),
                    ],
                    stops: const [0.0, 0.40, 1.0],
                  ),
                ),
              ),
              Positioned.fill(
                child: IgnorePointer(
                  child: CustomPaint(
                    painter: _ParticlePainter(
                      animation: _particleController,
                    ),
                  ),
                ),
              ),
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1200),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: mobile ? 55 : 70,
                    ),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: SizedBox(
                        width: mobile ? double.infinity : 560,
                        child: FadeTransition(
                          opacity: _heroFade,
                          child: SlideTransition(
                            position: _heroSlide,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 15,
                                    vertical: 9,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(30),
                                    border: Border.all(
                                      color: Colors.white38,
                                    ),
                                    color: navy.withOpacity(0.35),
                                  ),
                                  child: const Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.circle,
                                        color: orange,
                                        size: 9,
                                      ),
                                      SizedBox(width: 10),
                                      Text(
                                        'INSIGHTS / IDEAS / PERSPECTIVES',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w800,
                                          letterSpacing: 1,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 25),
                                Text.rich(
                                  TextSpan(
                                    children: [
                                      const TextSpan(
                                        text: 'Ideas. Insights.\n',
                                        style: TextStyle(
                                          color: Colors.white,
                                        ),
                                      ),
                                      TextSpan(
                                        text: 'Innovation.',
                                        style: TextStyle(color: orange),
                                      ),
                                    ],
                                  ),
                                  style: TextStyle(
                                    fontSize: mobile ? 43 : 66,
                                    height: 1.08,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: -2,
                                  ),
                                ),
                                const SizedBox(height: 22),
                                const Text(
                                  'Explore our latest thoughts on technology, '
                                  'design, and the future of digital.',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 16,
                                    height: 1.8,
                                  ),
                                ),
                                const SizedBox(height: 28),
                                _buildDynamicSearchBar(mobile),
                              ],
                            ),
                          ),
                        ),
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

  // SEARCH BAR

  Widget _buildDynamicSearchBar(bool mobile) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      width: mobile ? double.infinity : 390,
      height: 54,
      padding: const EdgeInsets.symmetric(horizontal: 17),
      decoration: BoxDecoration(
        color: navy.withOpacity(0.65),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: _searchFocus.hasFocus ? orange : Colors.white38,
          width: _searchFocus.hasFocus ? 1.6 : 1,
        ),
        boxShadow: [
          if (_searchFocus.hasFocus)
            BoxShadow(
              color: orange.withOpacity(0.20),
              blurRadius: 18,
              spreadRadius: 1,
            ),
        ],
      ),
      child: Row(
        children: [
          const Icon(
            Icons.search_rounded,
            color: orange,
            size: 23,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Stack(
              alignment: Alignment.centerLeft,
              children: [
                if (_searchController.text.isEmpty)
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 450),
                    transitionBuilder: (child, animation) {
                      return FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0, 0.35),
                            end: Offset.zero,
                          ).animate(animation),
                          child: child,
                        ),
                      );
                    },
                    child: Text(
                      _searchHints[_placeholderIndex],
                      key: ValueKey(_placeholderIndex),
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ),
                TextField(
                  controller: _searchController,
                  focusNode: _searchFocus,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                  cursorColor: orange,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ],
            ),
          ),
          if (_searchQuery.isNotEmpty)
            IconButton(
              tooltip: 'Clear search',
              onPressed: () {
                _searchController.clear();
                _searchFocus.unfocus();
              },
              icon: const Icon(
                Icons.close_rounded,
                color: Colors.white70,
                size: 20,
              ),
            ),
        ],
      ),
    );
  }

  // FEATURED STORIES

  Widget _featuredSection() {
    final articles = filteredFeatured;

    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 65,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: _RevealOnLoad(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _eyebrow('FEATURED STORIES'),
                const SizedBox(height: 12),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final mobile = constraints.maxWidth < 650;

                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Ideas worth thinking about.',
                                style: TextStyle(
                                  color: navy,
                                  fontSize: mobile ? 27 : 34,
                                  height: 1.2,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: -1,
                                ),
                              ),
                              const SizedBox(height: 9),
                              const Text(
                                'Explore our latest thoughts, perspectives and '
                                'ideas from the Bitstorm team.',
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 14,
                                  height: 1.7,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (!mobile) ...[
                          const SizedBox(width: 20),
                          TextButton(
                            onPressed: () {
                              _searchController.clear();
                              _searchFocus.unfocus();
                            },
                            style: TextButton.styleFrom(
                              foregroundColor: orange,
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'VIEW ALL ARTICLES',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 0.7,
                                  ),
                                ),
                                SizedBox(width: 9),
                                Icon(
                                  Icons.arrow_forward_rounded,
                                  size: 17,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    );
                  },
                ),
                const SizedBox(height: 30),
                if (articles.isEmpty)
                  _emptySearchResult()
                else
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final columns = constraints.maxWidth > 850
                          ? 3
                          : constraints.maxWidth > 560
                              ? 2
                              : 1;

                      const gap = 18.0;

                      final cardWidth = columns == 1
                          ? constraints.maxWidth
                          : (constraints.maxWidth -
                                  gap * (columns - 1)) /
                              columns;

                      return Wrap(
                        spacing: gap,
                        runSpacing: 20,
                        children: articles.map((article) {
                          return SizedBox(
                            width: cardWidth,
                            child: _FeaturedArticleCard(
                              article: article,
                              onTap: () {
                                _openBlogDetail(
                                  title: article.title,
                                  category: article.category,
                                  imageUrl: article.imageUrl,
                                  date: article.date,
                                );
                              },
                            ),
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

  // LATEST INSIGHTS

  Widget _latestInsightsSection() {
    final articles = filteredLatest;

    return Container(
      width: double.infinity,
      color: lightBg,
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 80,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: _RevealOnLoad(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _eyebrow('LATEST INSIGHTS'),
                const SizedBox(height: 15),
                const Text(
                  'More ideas. More perspectives.',
                  style: TextStyle(
                    color: navy,
                    fontSize: 36,
                    height: 1.2,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -1,
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Explore practical insights, industry knowledge and fresh '
                  'perspectives from the world of technology and creativity.',
                  style: TextStyle(
                    color: textColor,
                    fontSize: 15,
                    height: 1.7,
                  ),
                ),
                const SizedBox(height: 28),
                if (articles.isEmpty)
                  _emptySearchResult()
                else
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final columns = constraints.maxWidth > 950
                          ? 3
                          : constraints.maxWidth > 550
                              ? 2
                              : 1;

                      return GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: articles.length,
                        gridDelegate:
                            SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: columns,
                          crossAxisSpacing: 22,
                          mainAxisSpacing: 28,
                          mainAxisExtent: 205,
                        ),
                        itemBuilder: (context, index) {
                          final article = articles[index];

                          return _LatestInsightCard(
                            article: article,
                            index: index,
                            onTap: () {
                              _openBlogDetail(
                                title: article.title,
                                category: 'LATEST INSIGHTS',
                                imageUrl: article.imageUrl,
                              );
                            },
                          );
                        },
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

  // EMPTY SEARCH RESULT

  Widget _emptySearchResult() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 35),
      child: Column(
        children: [
          Icon(
            Icons.search_off_rounded,
            size: 42,
            color: orange.withOpacity(0.8),
          ),
          const SizedBox(height: 12),
          const Text(
            'No matching articles found',
            style: TextStyle(
              color: navy,
              fontSize: 17,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 7),
          const Text(
            'Try searching with another keyword.',
            style: TextStyle(
              color: textColor,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  // CONTACT CTA

  Widget _contactSection(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(
        horizontal: 22,
        vertical: 75,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 25,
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
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: orange.withOpacity(0.18),
        ),
      ),
      child: _RevealOnLoad(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final mobile = constraints.maxWidth < 600;

            return Column(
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
                Text(
                  'Get started now',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: navy,
                    fontSize: mobile ? 29 : 38,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 18),
                const SizedBox(
                  width: 650,
                  child: Text(
                    'If you would like to work with us or just want to get '
                    'in touch, we’d love to hear from you!',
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
                    _handleNavigation(context, 'LET’S TALK');
                  },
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
            );
          },
        ),
      ),
    );
  }

  // SECTION EYEBROW

  Widget _eyebrow(String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 3,
          width: 28,
          decoration: BoxDecoration(
            color: orange,
            borderRadius: BorderRadius.circular(5),
          ),
        ),
        const SizedBox(width: 11),
        Text(
          label,
          style: const TextStyle(
            color: orange,
            fontSize: 11,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.7,
          ),
        ),
      ],
    );
  }
}

// =====================================================
// ANIMATED PARTICLE BACKGROUND
// =====================================================

class _ParticlePainter extends CustomPainter {
  final Animation<double> animation;

  static const int particleCount = 58;

  _ParticlePainter({required this.animation})
      : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;

    final progress = animation.value;

    _drawGlow(
      canvas,
      Offset(
        size.width * (0.78 + 0.035 * math.sin(progress * 2 * math.pi)),
        size.height * 0.25,
      ),
      size.width * 0.23,
      const Color(0xFFD97745),
      0.13,
    );

    _drawGlow(
      canvas,
      Offset(
        size.width * (0.88 + 0.025 * math.cos(progress * 2 * math.pi)),
        size.height * 0.78,
      ),
      size.width * 0.19,
      const Color(0xFF3985C8),
      0.12,
    );

    final points = <Offset>[];
    final opacities = <double>[];

    for (int i = 0; i < particleCount; i++) {
      final seed = i.toDouble();

      final baseX = _fraction(i * 0.6180339887 + 0.13);
      final baseY = _fraction(i * 0.7548776662 + 0.27);

      final phase = seed * 1.73;
      final speed = 0.45 + (i % 5) * 0.12;

      final x = (baseX +
              0.018 * math.sin(progress * 2 * math.pi * speed + phase)) %
          1.0;

      final y = (baseY +
              0.035 * math.cos(progress * 2 * math.pi * speed + phase)) %
          1.0;

      final twinkle =
          0.5 + 0.5 * math.sin(progress * 2 * math.pi * 1.5 + phase);

      points.add(Offset(x * size.width, y * size.height));
      opacities.add(0.18 + twinkle * 0.48);
    }

    final linePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.7;

    for (int i = 0; i < points.length; i++) {
      for (int j = i + 1; j < points.length; j++) {
        final distance = (points[i] - points[j]).distance;

        if (distance < size.width * 0.115) {
          final opacity =
              (1 - distance / (size.width * 0.115)) * 0.16;
          linePaint.color = Colors.white.withOpacity(opacity);
          canvas.drawLine(points[i], points[j], linePaint);
        }
      }
    }

    for (int i = 0; i < points.length; i++) {
      final radius = 1.1 + (i % 4) * 0.45;
      final opacity = opacities[i];

      final isOrange = i % 7 == 0;
      final dotColor = isOrange
          ? const Color(0xFFD97745)
          : const Color(0xFFB8D5F5);

      final glowPaint = Paint()
        ..color = dotColor.withOpacity(opacity * 0.24)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5);

      final dotPaint = Paint()
        ..color = dotColor.withOpacity(opacity);

      canvas.drawCircle(points[i], radius * 3.0, glowPaint);
      canvas.drawCircle(points[i], radius, dotPaint);
    }

    for (int i = 0; i < 5; i++) {
      final phase = progress * 2 * math.pi + i * 1.25;

      final position = Offset(
        size.width * (0.60 + 0.28 * (i / 5)),
        size.height * (0.18 + 0.16 * i) + 10 * math.sin(phase),
      );

      final opacity =
          0.20 + 0.25 * (0.5 + 0.5 * math.sin(phase));

      final paint = Paint()
        ..color = const Color(0xFFD97745).withOpacity(opacity)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 7);

      canvas.drawCircle(position, 3.2, paint);
    }
  }

  double _fraction(double value) {
    return value - value.floorToDouble();
  }

  void _drawGlow(
    Canvas canvas,
    Offset center,
    double radius,
    Color color,
    double opacity,
  ) {
    final paint = Paint()
      ..shader = RadialGradient(
        colors: [
          color.withOpacity(opacity),
          color.withOpacity(opacity * 0.35),
          color.withOpacity(0),
        ],
        stops: const [0, 0.48, 1],
      ).createShader(
        Rect.fromCircle(center: center, radius: radius),
      );

    canvas.drawCircle(center, radius, paint);
  }

  @override
  bool shouldRepaint(covariant _ParticlePainter oldDelegate) {
    return oldDelegate.animation != animation;
  }
}

// =====================================================
// SECTION REVEAL ANIMATION
// =====================================================

class _RevealOnLoad extends StatefulWidget {
  final Widget child;

  const _RevealOnLoad({required this.child});

  @override
  State<_RevealOnLoad> createState() => _RevealOnLoadState();
}

class _RevealOnLoadState extends State<_RevealOnLoad>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 850),
    );

    _fade = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );

    _slide = Tween<Offset>(
      begin: const Offset(0, 0.07),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutCubic,
      ),
    );

    _controller.forward();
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
// DATA MODELS
// =====================================================

class _BlogArticle {
  final String date;
  final String title;
  final String category;
  final String imageUrl;
  final IconData icon;
  final List<Color> colors;

  const _BlogArticle({
    required this.date,
    required this.title,
    required this.category,
    required this.imageUrl,
    required this.icon,
    required this.colors,
  });
}

class _LatestBlog {
  final String title;
  final String imageUrl;
  final IconData icon;

  const _LatestBlog({
    required this.title,
    required this.imageUrl,
    required this.icon,
  });
}

// =====================================================
// FEATURED ARTICLE CARD
// =====================================================

class _FeaturedArticleCard extends StatefulWidget {
  final _BlogArticle article;
  final VoidCallback onTap;

  const _FeaturedArticleCard({
    required this.article,
    required this.onTap,
  });

  @override
  State<_FeaturedArticleCard> createState() =>
      _FeaturedArticleCardState();
}

class _FeaturedArticleCardState
    extends State<_FeaturedArticleCard> {
  bool _hovered = false;

  static const Color navy = Color(0xFF101C36);
  static const Color orange = Color(0xFFD97745);

  Widget _buildFeaturedImage(_BlogArticle article) {
    if (article.imageUrl.startsWith('assets/')) {
      return Image.asset(
        article.imageUrl,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return _featuredImageFallback(article);
        },
      );
    }

    return Image.network(
      article.imageUrl,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return _featuredImageFallback(article);
      },
    );
  }

  Widget _featuredImageFallback(_BlogArticle article) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: article.colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: Icon(
          article.icon,
          color: Colors.white.withOpacity(0.75),
          size: 65,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final article = widget.article;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeOutCubic,
          transform: Matrix4.translationValues(
            0,
            _hovered ? -7 : 0,
            0,
          ),
          height: 280,
          decoration: BoxDecoration(
            color: navy,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: navy.withOpacity(_hovered ? 0.20 : 0.08),
                blurRadius: _hovered ? 28 : 14,
                offset: Offset(0, _hovered ? 15 : 7),
              ),
              if (_hovered)
                BoxShadow(
                  color: orange.withOpacity(0.13),
                  blurRadius: 22,
                  spreadRadius: 1,
                ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Stack(
              fit: StackFit.expand,
              children: [
                AnimatedScale(
                  scale: _hovered ? 1.09 : 1,
                  duration: const Duration(milliseconds: 650),
                  curve: Curves.easeOutCubic,
                  child: _buildFeaturedImage(article),
                ),

                // Overlay appears only on hover.
                AnimatedOpacity(
                  opacity: _hovered ? 1 : 0,
                  duration: const Duration(milliseconds: 350),
                  curve: Curves.easeInOut,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          navy.withOpacity(0.15),
                          navy.withOpacity(0.40),
                          navy.withOpacity(0.96),
                        ],
                        stops: const [0.0, 0.38, 1.0],
                      ),
                    ),
                  ),
                ),

                // Text and details appear only on hover.
                IgnorePointer(
                  ignoring: !_hovered,
                  child: AnimatedOpacity(
                    opacity: _hovered ? 1 : 0,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    child: AnimatedSlide(
                      offset: _hovered
                          ? Offset.zero
                          : const Offset(0, 0.08),
                      duration: const Duration(milliseconds: 350),
                      curve: Curves.easeOutCubic,
                      child: Stack(
                        children: [
                          Positioned(
                            top: 17,
                            left: 17,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 7,
                              ),
                              decoration: BoxDecoration(
                                color: navy.withOpacity(0.78),
                                borderRadius: BorderRadius.circular(30),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.55),
                                  width: 0.8,
                                ),
                              ),
                              child: Text(
                                article.date,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            left: 20,
                            right: 18,
                            bottom: 18,
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  article.title,
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 17,
                                    height: 1.35,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: -0.25,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Row(
                                  children: [
                                    Icon(
                                      article.icon,
                                      color: orange,
                                      size: 17,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        article.category,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: orange,
                                          fontSize: 9,
                                          fontWeight: FontWeight.w900,
                                          letterSpacing: 0.8,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    AnimatedContainer(
                                      duration:
                                          const Duration(milliseconds: 280),
                                      width: 37,
                                      height: 37,
                                      decoration: BoxDecoration(
                                        color: orange,
                                        borderRadius:
                                            BorderRadius.circular(50),
                                        boxShadow: [
                                          BoxShadow(
                                            color:
                                                orange.withOpacity(0.35),
                                            blurRadius: 12,
                                          ),
                                        ],
                                      ),
                                      child: const Icon(
                                        Icons.arrow_outward_rounded,
                                        color: Colors.white,
                                        size: 18,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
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
        ),
      ),
    );
  }
}

// =====================================================
// LATEST INSIGHT CARD
// =====================================================

class _LatestInsightCard extends StatefulWidget {
  final _LatestBlog article;
  final int index;
  final VoidCallback onTap;

  const _LatestInsightCard({
    required this.article,
    required this.index,
    required this.onTap,
  });

  @override
  State<_LatestInsightCard> createState() =>
      _LatestInsightCardState();
}

class _LatestInsightCardState extends State<_LatestInsightCard> {
  bool _hovered = false;

  static const Color navy = Color(0xFF101C36);
  static const Color orange = Color(0xFFD97745);

  Widget _buildArticleImage(_LatestBlog article) {
    if (article.imageUrl.startsWith('assets/')) {
      return Image.asset(
        article.imageUrl,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return _imageFallback(article);
        },
      );
    }

    return Image.network(
      article.imageUrl,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return _imageFallback(article);
      },
    );
  }

  Widget _imageFallback(_LatestBlog article) {
    return Container(
      color: const Color(0xFFE8EBF2),
      child: Icon(
        article.icon,
        color: orange,
        size: 36,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final article = widget.article;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(
        milliseconds: 550 + widget.index * 100,
      ),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - value)),
            child: child,
          ),
        );
      },
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            transform: Matrix4.translationValues(
              0,
              _hovered ? -5 : 0,
              0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(9),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        AnimatedScale(
                          scale: _hovered ? 1.07 : 1,
                          duration: const Duration(milliseconds: 350),
                          child: _buildArticleImage(article),
                        ),
                        Positioned(
                          left: 10,
                          bottom: 10,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: navy.withOpacity(0.88),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              article.icon,
                              color: orange,
                              size: 19,
                            ),
                          ),
                        ),
                        Positioned(
                          right: 12,
                          top: 12,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: _hovered
                                  ? orange
                                  : navy.withOpacity(0.85),
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: const Icon(
                              Icons.arrow_outward_rounded,
                              color: Colors.white,
                              size: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  article.title,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: _hovered ? orange : navy,
                    fontSize: 14,
                    height: 1.45,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
