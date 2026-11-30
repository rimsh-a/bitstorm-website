
import 'package:flutter/material.dart';

class BrandSection extends StatefulWidget {
  final bool showHeader;

  const BrandSection({
    super.key,
    this.showHeader = true,
  });

  @override
  State<BrandSection> createState() => _BrandSectionState();
}

class _BrandSectionState extends State<BrandSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  ScrollPosition? _scrollPosition;

  bool _hasAnimated = false;
  int activeIndex = -1;

  static const Color background = Color(0xFFF8F9FC);
  static const Color navy = Color(0xFF111827);
  static const Color orange = Color(0xFFD97745);
  static const Color lightOrange = Color(0xFFFFEEE5);

  final List<_Brand> brands = const [
    _Brand('Web Project 01', 'assets/images/client-abyssal.png'),
    _Brand('Web Project 02', 'assets/images/client-alhabib.png'),
    _Brand('Corporate Project', 'assets/images/client-arbear.png'),
    _Brand('Landing Page', 'assets/images/client-kanaan.png'),
    _Brand('Kanan Enterprises', 'assets/images/client-landing.png'),
    _Brand('Moon Light', 'assets/images/client-moonlight.png'),
    _Brand('Pet Duniya', 'assets/images/client-petduniya.png'),
    _Brand('Supra Brothers', 'assets/images/client-supra.png'),
    _Brand('Virtual Glam', 'assets/images/client-virtualglam.png'),
  ];

  final List<Offset> desktopPositions = const [
    Offset(0.02, 0.08),
    Offset(0.36, 0.00),
    Offset(0.72, 0.10),
    Offset(0.14, 0.40),
    Offset(0.48, 0.34),
    Offset(0.78, 0.42),
    Offset(0.00, 0.75),
    Offset(0.38, 0.72),
    Offset(0.73, 0.75),
  ];

  final List<Offset> mobilePositions = const [
    Offset(0.00, 0.01),
    Offset(0.53, 0.12),
    Offset(0.04, 0.23),
    Offset(0.51, 0.34),
    Offset(0.00, 0.45),
    Offset(0.53, 0.56),
    Offset(0.04, 0.67),
    Offset(0.51, 0.78),
    Offset(0.15, 0.88),
  ];

  final List<double> rotations = const [
    -0.18, 0.12, -0.10,
    0.16, -0.08, 0.14,
    -0.13, 0.10, -0.16,
  ];

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final position = Scrollable.maybeOf(context)?.position;

    if (_scrollPosition != position) {
      _scrollPosition?.removeListener(_checkVisibility);
      _scrollPosition = position;
      _scrollPosition?.addListener(_checkVisibility);
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkVisibility();
    });
  }

  void _checkVisibility() {
    if (_hasAnimated || !mounted) return;

    final renderObject = context.findRenderObject();

    if (renderObject is! RenderBox || !renderObject.hasSize) {
      return;
    }

    final top = renderObject.localToGlobal(Offset.zero).dy;
    final bottom = top + renderObject.size.height;
    final screenHeight = MediaQuery.of(context).size.height;

    if (top < screenHeight * 0.85 && bottom > 0) {
      _hasAnimated = true;
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _scrollPosition?.removeListener(_checkVisibility);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: background,
      padding: EdgeInsets.symmetric(
        horizontal: 24,
        vertical: widget.showHeader ? 85 : 0,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              if (widget.showHeader) ...[
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: lightOrange,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Text(
                    'OUR PORTFOLIO',
                    style: TextStyle(
                      color: orange,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 2,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Brands We Bring to Life.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: navy,
                    fontSize: 38,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -1.2,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'A collection of digital experiences, made to stand out.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF6B7280),
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 55),
              ],

              LayoutBuilder(
                builder: (context, constraints) {
                  final mobile = constraints.maxWidth < 650;
                  final areaHeight = mobile ? 700.0 : 520.0;

                  final logoWidth = mobile
                      ? constraints.maxWidth * 0.30
                      : constraints.maxWidth * 0.19;

                  final positions =
                      mobile ? mobilePositions : desktopPositions;

                  final center = Offset(
                    (constraints.maxWidth - logoWidth) / 2,
                    (areaHeight - logoWidth * 0.65) / 2,
                  );

                  return SizedBox(
                    width: double.infinity,
                    height: areaHeight,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: List.generate(brands.length, (index) {
                        final target = Offset(
                          positions[index].dx *
                              (constraints.maxWidth - logoWidth),
                          positions[index].dy *
                              (areaHeight - logoWidth * 0.65),
                        );

                        return AnimatedBuilder(
                          animation: _controller,
                          builder: (context, child) {
                            final start = index * 0.035;
                            final end =
                                (start + 0.72).clamp(0.0, 1.0);

                            final animation = CurvedAnimation(
                              parent: _controller,
                              curve: Interval(
                                start,
                                end,
                                curve: Curves.easeOutBack,
                              ),
                            );

                            final progress = animation.value;

                            final currentPosition = Offset.lerp(
                              center,
                              target,
                              progress,
                            )!;

                            return Positioned(
                              left: currentPosition.dx,
                              top: currentPosition.dy,
                              width: logoWidth,
                              child: Opacity(
                                opacity: progress.clamp(0.0, 1.0),
                                child: Transform.rotate(
                                  angle: rotations[index] *
                                      (1 - progress),
                                  child: child,
                                ),
                              ),
                            );
                          },
                          child: _logo(index, logoWidth),
                        );
                      }),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _logo(int index, double width) {
    final brand = brands[index];
    final hovered = activeIndex == index;

    return MouseRegion(
      onEnter: (_) {
        setState(() => activeIndex = index);
      },
      onExit: (_) {
        if (activeIndex == index) {
          setState(() => activeIndex = -1);
        }
      },
      child: GestureDetector(
        onTap: () {
          setState(() {
            activeIndex = hovered ? -1 : index;
          });
        },
        child: AnimatedScale(
          scale: hovered ? 1.22 : 1.0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutBack,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: hovered ? Colors.white : Colors.transparent,
              borderRadius: BorderRadius.circular(14),
              boxShadow: hovered
                  ? [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 22,
                        offset: const Offset(0, 8),
                      ),
                    ]
                  : [],
            ),
            child: Image.asset(
              brand.image,
              width: width,
              height: width * 0.65,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return SizedBox(
                  width: width,
                  height: width * 0.65,
                  child: Center(
                    child: Text(
                      brand.name,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: navy,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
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

class _Brand {
  final String name;
  final String image;

  const _Brand(this.name, this.image);
}
