
import 'package:flutter/material.dart';

import '../widgets/navbar.dart';
import '../widgets/footer.dart';
import '../pages/landing_page.dart';
import '../pages/portfolio_page.dart';
import '../pages/services_page.dart';
import '../pages/career_page.dart';
import '../pages/blog_page.dart';
import '../pages/community_values_page.dart';

class LetsTalkPage extends StatefulWidget {
  const LetsTalkPage({super.key});

  @override
  State<LetsTalkPage> createState() => _LetsTalkPageState();
}

class _LetsTalkPageState extends State<LetsTalkPage>
    with SingleTickerProviderStateMixin {
  static const Color navy = Color(0xFF101C36);
  static const Color orange = Color(0xFFD97745);
  static const Color lightBg = Color(0xFFF7F8FC);
  static const Color textColor = Color(0xFF596276);

  final _formKey = GlobalKey<FormState>();

  // Scroll and visibility detection for detail cards.
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _detailsSectionKey = GlobalKey();

  bool _cardsVisible = false;
  bool _visibilityCheckScheduled = false;
  int _cardsAnimationKey = 0;

  final Set<int> _hoveredDetailCards = {};

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _subjectController = TextEditingController();
  final _messageController = TextEditingController();

  late final AnimationController _heroController;
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _heroController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2100),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _heroController,
      curve: Curves.easeInOutCubic,
    );

    // Hero text slides upward from below.
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.55),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _heroController,
       curve: Curves.easeInOutCubic,
      ),
    );

    _heroController.forward();

    _scrollController.addListener(_onScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkDetailsVisibility();
    });
  }

  void _onScroll() {
    if (_visibilityCheckScheduled) return;

    _visibilityCheckScheduled = true;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _visibilityCheckScheduled = false;

      if (mounted) {
        _checkDetailsVisibility();
      }
    });
  }

  void _checkDetailsVisibility() {
    final sectionContext = _detailsSectionKey.currentContext;

    if (sectionContext == null) return;

    final renderObject = sectionContext.findRenderObject();

    if (renderObject is! RenderBox || !renderObject.attached) return;

    final position = renderObject.localToGlobal(Offset.zero);
    final sectionTop = position.dy;
    final sectionBottom = sectionTop + renderObject.size.height;

    final screenHeight = MediaQuery.sizeOf(context).height;

    // Trigger when the section enters the visible screen area.
    final isVisible =
        sectionTop < screenHeight * 0.85 &&
        sectionBottom > screenHeight * 0.15;

    if (isVisible != _cardsVisible) {
      setState(() {
        _cardsVisible = isVisible;

        // A new key restarts the entrance animation on every entry.
        if (isVisible) {
          _cardsAnimationKey++;
        }
      });
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();

    _heroController.dispose();

    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _subjectController.dispose();
    _messageController.dispose();

    super.dispose();
  }

  void _handleNavigation(BuildContext context, String page) {
    switch (page.trim().replaceAll('’', "'")) {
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

      case 'Blog':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => BlogPage(),
          ),
        );
        break;

      case 'Community & Values':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => CommunityPage(),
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

  void _submitForm() {
    if (!_formKey.currentState!.validate()) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Your form is validated. Connect an email service or backend to receive messages.',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            NavBar(
              onNavigate: (page) {
                _handleNavigation(context, page);
              },
            ),
            _heroSection(),
            _contactSection(),
            _contactDetailsSection(),
            _bottomCta(),
            const FooterSection(),
          ],
        ),
      ),
    );
  }

  // =====================================================
  // HERO SECTION
  // =====================================================

  Widget _heroSection() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final mobile = constraints.maxWidth < 750;

        return Container(
          width: double.infinity,
          height: mobile ? 430 : 510,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF101C36),
                Color(0xFF172B4B),
                Color(0xFF253C5B),
              ],
            ),
          ),
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              Positioned(
                right: mobile ? -100 : 20,
                top: -130,
                child: _glowCircle(
                  380,
                  orange.withOpacity(0.14),
                ),
              ),
              Positioned(
                right: mobile ? -70 : 160,
                bottom: -190,
                child: _glowCircle(
                  400,
                  const Color(0xFF4C79AE).withOpacity(0.17),
                ),
              ),
              Positioned(
                right: mobile ? 25 : 130,
                top: 90,
                child: Icon(
                  Icons.chat_bubble_outline_rounded,
                  size: mobile ? 90 : 160,
                  color: Colors.white.withOpacity(0.045),
                ),
              ),
              Positioned(
                right: mobile ? 90 : 330,
                bottom: 80,
                child: Icon(
                  Icons.mail_outline_rounded,
                  size: mobile ? 45 : 75,
                  color: orange.withOpacity(0.18),
                ),
              ),
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1200),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: SlideTransition(
                        position: _slideAnimation,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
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
                                  color: Colors.white30,
                                ),
                                color: Colors.white.withOpacity(0.06),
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
                                    'LET’S START A CONVERSATION',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 1.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 28),
                            Text.rich(
                              TextSpan(
                                children: [
                                  const TextSpan(
                                    text: 'Any questions?\n',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  TextSpan(
                                    text: 'Simply ask us!',
                                    style: TextStyle(color: orange),
                                  ),
                                ],
                              ),
                              style: TextStyle(
                                fontSize: mobile ? 43 : 66,
                                height: 1.12,
                                fontWeight: FontWeight.w900,
                                letterSpacing: -2,
                              ),
                            ),
                            const SizedBox(height: 22),
                            ConstrainedBox(
                              constraints: const BoxConstraints(
                                maxWidth: 550,
                              ),
                              child: const Text(
                                'Have a project in mind, a question to ask, '
                                'or simply want to connect? We’re here to help '
                                'turn your ideas into something meaningful.',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 16,
                                  height: 1.8,
                                ),
                              ),
                            ),
                            const SizedBox(height: 30),
                            Row(
                              children: [
                                Container(
                                  width: 42,
                                  height: 2,
                                  color: orange,
                                ),
                                const SizedBox(width: 12),
                                const Text(
                                  'YOUR NEXT BIG IDEA STARTS HERE',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 1.3,
                                  ),
                                ),
                              ],
                            ),
                          ],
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

  Widget _glowCircle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        boxShadow: [
          BoxShadow(
            color: color,
            blurRadius: 100,
            spreadRadius: 50,
          ),
        ],
      ),
    );
  }

  // =====================================================
  // CONTACT FORM SECTION
  // =====================================================

  Widget _contactSection() {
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
              final mobile = constraints.maxWidth < 850;

              if (mobile) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _contactIntro(),
                    const SizedBox(height: 40),
                    _contactForm(),
                  ],
                );
              }

              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 5,
                    child: Padding(
                      padding: const EdgeInsets.only(
                        right: 55,
                        top: 12,
                      ),
                      child: _contactIntro(),
                    ),
                  ),
                  Expanded(
                    flex: 6,
                    child: _contactForm(),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _contactIntro() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _eyebrow('GET IN TOUCH'),
        const SizedBox(height: 20),
        const Text(
          'We’ve been\nwaiting for you!',
          style: TextStyle(
            color: navy,
            fontSize: 43,
            height: 1.15,
            fontWeight: FontWeight.w900,
            letterSpacing: -1.5,
          ),
        ),
        const SizedBox(height: 22),
        const Text(
          'Add the best talent on the market, an agile skilled '
          'management and seamless involvement.',
          style: TextStyle(
            color: textColor,
            fontSize: 16,
            height: 1.8,
          ),
        ),
        const SizedBox(height: 38),
        const Text(
          'We want to hear from you.',
          style: TextStyle(
            color: navy,
            fontSize: 21,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 9),
        const Text(
          'Let us know how we can help!',
          style: TextStyle(
            color: textColor,
            fontSize: 14,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 30),
        _contactInfoRow(
          Icons.email_outlined,
          'GENERAL INFO',
          'info@bitstormsolutions.com',
        ),
        const SizedBox(height: 22),
        _contactInfoRow(
          Icons.support_agent_rounded,
          'HR CONTACT',
          'hr@bitstormsolutions.com',
        ),
        const SizedBox(height: 22),
        _contactInfoRow(
          Icons.location_on_outlined,
          'OUR OFFICE',
          'AR Plaza, Gujranwala, Punjab 52250, Pakistan',
        ),
      ],
    );
  }

  Widget _contactInfoRow(
    IconData icon,
    String label,
    String value,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: orange.withOpacity(0.10),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            color: orange,
            size: 21,
          ),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: navy,
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 6),
              SelectableText(
                value,
                style: const TextStyle(
                  color: textColor,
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

  // =====================================================
  // FORM
  // =====================================================

  Widget _contactForm() {
    return Container(
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: lightBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFE9ECF2),
        ),
        boxShadow: [
          BoxShadow(
            color: navy.withOpacity(0.045),
            blurRadius: 30,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Let’s talk about your project.',
              style: TextStyle(
                color: navy,
                fontSize: 24,
                fontWeight: FontWeight.w900,
                letterSpacing: -0.6,
              ),
            ),
            const SizedBox(height: 9),
            const Text(
              'Fill out the form below and tell us a little about what you need.',
              style: TextStyle(
                color: textColor,
                fontSize: 13,
                height: 1.7,
              ),
            ),
            const SizedBox(height: 28),

            _fieldLabel('Your Name *'),
            const SizedBox(height: 9),
            _buildTextField(
              controller: _nameController,
              hint: 'Enter your full name',
              icon: Icons.person_outline_rounded,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter your name';
                }
                return null;
              },
            ),

            const SizedBox(height: 20),
            _fieldLabel('Email Address *'),
            const SizedBox(height: 9),
            _buildTextField(
              controller: _emailController,
              hint: 'Enter your email address',
              icon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter your email';
                }

                final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+$');

                if (!emailRegex.hasMatch(value.trim())) {
                  return 'Please enter a valid email address';
                }

                return null;
              },
            ),

            const SizedBox(height: 20),
            _fieldLabel('Phone Number'),
            const SizedBox(height: 9),
            _buildTextField(
              controller: _phoneController,
              hint: 'Enter your phone number',
              icon: Icons.phone_outlined,
              keyboardType: TextInputType.phone,
            ),

            const SizedBox(height: 20),
            _fieldLabel('Subject *'),
            const SizedBox(height: 9),
            _buildTextField(
              controller: _subjectController,
              hint: 'What would you like to discuss?',
              icon: Icons.subject_rounded,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a subject';
                }
                return null;
              },
            ),

            const SizedBox(height: 20),
            _fieldLabel('Your Message *'),
            const SizedBox(height: 9),
            _buildTextField(
              controller: _messageController,
              hint: 'Tell us about your project or inquiry...',
              icon: Icons.message_outlined,
              maxLines: 5,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter your message';
                }
                return null;
              },
            ),

            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: orange,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(7),
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'SEND MESSAGE',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.2,
                      ),
                    ),
                    SizedBox(width: 12),
                    Icon(
                      Icons.arrow_forward_rounded,
                      size: 18,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _fieldLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        color: navy,
        fontSize: 12,
        fontWeight: FontWeight.w800,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    String? Function(String?)? validator,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      validator: validator,
      style: const TextStyle(
        color: navy,
        fontSize: 13,
      ),
      cursorColor: orange,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(
          color: Color(0xFF9AA2B1),
          fontSize: 12,
        ),
        prefixIcon: maxLines == 1
            ? Icon(
                icon,
                color: orange,
                size: 19,
              )
            : null,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(7),
          borderSide: const BorderSide(
            color: Color(0xFFE2E6EE),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(7),
          borderSide: const BorderSide(
            color: Color(0xFFE2E6EE),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(7),
          borderSide: const BorderSide(
            color: orange,
            width: 1.5,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(7),
          borderSide: const BorderSide(
            color: Colors.redAccent,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(7),
          borderSide: const BorderSide(
            color: Colors.redAccent,
            width: 1.5,
          ),
        ),
      ),
    );
  }

  // =====================================================
  // CONTACT DETAILS - CONNECT WITH BITSTORM
  // =====================================================

  Widget _contactDetailsSection() {
    return Container(
      key: _detailsSectionKey,
      width: double.infinity,
      color: lightBg,
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 75,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              _eyebrow('CONNECT WITH BITSTORM'),
              const SizedBox(height: 15),
              const Text(
                'We’re always happy to connect.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: navy,
                  fontSize: 34,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Whether you have a question or a new idea, '
                'we would love to hear from you.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: textColor,
                  fontSize: 14,
                  height: 1.7,
                ),
              ),
              const SizedBox(height: 38),

              LayoutBuilder(
                builder: (context, constraints) {
                  final columns = constraints.maxWidth > 800
                      ? 3
                      : constraints.maxWidth > 520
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
                    runSpacing: gap,
                    children: [
                      SizedBox(
                        width: cardWidth,
                        child: _detailCard(
                          0,
                          Icons.email_outlined,
                          'General Information',
                          'info@bitstormsolutions.com',
                        ),
                      ),
                      SizedBox(
                        width: cardWidth,
                        child: _detailCard(
                          1,
                          Icons.support_agent_rounded,
                          'HR & Careers',
                          'hr@bitstormsolutions.com',
                        ),
                      ),
                      SizedBox(
                        width: cardWidth,
                        child: _detailCard(
                          2,
                          Icons.location_on_outlined,
                          'Visit Our Office',
                          'AR Plaza, Gujranwala, Punjab 52250, Pakistan',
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

  // =====================================================
  // ANIMATED DETAIL CARDS
  // =====================================================

  Widget _detailCard(
    int index,
    IconData icon,
    String title,
    String description,
  ) {
    final isHovered = _hoveredDetailCards.contains(index);

    return TweenAnimationBuilder<double>(
      key: ValueKey(
        'detail-card-$index-$_cardsAnimationKey',
      ),
      tween: Tween<double>(
        begin: 0,
        end: _cardsVisible ? 1 : 0,
      ),
      duration: Duration(
        milliseconds: 650 + (index * 180),
      ),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(
              0,
              40 * (1 - value),
            ),
            child: child,
          ),
        );
      },
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) {
          setState(() {
            _hoveredDetailCards.add(index);
          });
        },
        onExit: (_) {
          setState(() {
            _hoveredDetailCards.remove(index);
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          transform: Matrix4.translationValues(
            0,
            isHovered ? -9 : 0,
            0,
          ),
          constraints: const BoxConstraints(minHeight: 190),
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isHovered
                  ? orange.withOpacity(0.55)
                  : const Color(0xFFE8EBF1),
            ),
            boxShadow: [
              BoxShadow(
                color: isHovered
                    ? orange.withOpacity(0.13)
                    : navy.withOpacity(0.035),
                blurRadius: isHovered ? 28 : 12,
                offset: Offset(
                  0,
                  isHovered ? 14 : 5,
                ),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutBack,
                width: 48,
                height: 48,
                transform: Matrix4.diagonal3Values(
                  isHovered ? 1.12 : 1.0,
                  isHovered ? 1.12 : 1.0,
                  1.0,
                ),
                decoration: BoxDecoration(
                  color: isHovered
                      ? orange
                      : orange.withOpacity(0.11),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  icon,
                  color: isHovered ? Colors.white : orange,
                  size: 23,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                title,
                style: const TextStyle(
                  color: navy,
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 9),
              Text(
                description,
                style: const TextStyle(
                  color: textColor,
                  fontSize: 12,
                  height: 1.7,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // =====================================================
  // BOTTOM CTA
  // =====================================================

  Widget _bottomCta() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(
        horizontal: 22,
        vertical: 75,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 25,
        vertical: 55,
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
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: orange.withOpacity(0.18),
        ),
      ),
      child: Column(
        children: [
          const Text(
            'HAVE AN IDEA?',
            style: TextStyle(
              color: orange,
              fontSize: 11,
              fontWeight: FontWeight.w900,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Let’s make something great together.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: navy,
              fontSize: 32,
              fontWeight: FontWeight.w900,
              letterSpacing: -1,
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'Great things start with a conversation. '
            'We’re ready when you are.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: textColor,
              fontSize: 14,
              height: 1.7,
            ),
          ),
          const SizedBox(height: 25),
          ElevatedButton(
            onPressed: () {
              final formContext = _formKey.currentContext;

              if (formContext != null) {
                Scrollable.ensureVisible(
                  formContext,
                  duration: const Duration(milliseconds: 700),
                  curve: Curves.easeInOutCubic,
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: orange,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(
                horizontal: 30,
                vertical: 18,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5),
              ),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'SEND US A MESSAGE',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1,
                  ),
                ),
                SizedBox(width: 10),
                Icon(
                  Icons.arrow_forward_rounded,
                  size: 17,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =====================================================
  // COMMON EYEBROW
  // =====================================================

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
