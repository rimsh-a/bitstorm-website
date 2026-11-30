
import 'dart:math' as math;
import 'package:flutter/material.dart';

class ProcessSection extends StatelessWidget {
  const ProcessSection({super.key});

  static const Color background = Color(0xFFF8F7F4);
  static const Color navy = Color(0xFF111827);
  static const Color blue = Color(0xFF4F7DF3);
  static const Color teal = Color(0xFF35B8A5);
  static const Color coral = Color(0xFFE88B72);

  static const List<_ProcessStep> steps = [
    _ProcessStep(
      number: '01',
      title: 'Discover the Vision',
      description:
          'We understand your business, your audience and the goals behind your idea.',
      icon: Icons.lightbulb_outline_rounded,
      color: blue,
    ),
    _ProcessStep(
      number: '02',
      title: 'Understand & Plan',
      description:
          'We explore the right strategy, define requirements and plan the best direction.',
      icon: Icons.travel_explore_rounded,
      color: teal,
    ),
    _ProcessStep(
      number: '03',
      title: 'Design & Create',
      description:
          'We turn ideas into thoughtful designs and build solutions that work.',
      icon: Icons.auto_awesome_rounded,
      color: coral,
    ),
    _ProcessStep(
      number: '04',
      title: 'Launch & Grow',
      description:
          'We test, deliver and help your digital product move forward with confidence.',
      icon: Icons.rocket_launch_rounded,
      color: blue,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: background,
      padding: const EdgeInsets.symmetric(vertical: 90, horizontal: 24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              const _SectionHeading(),
              const SizedBox(height: 55),
              LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth < 760) {
                    return const _MobileProcess();
                  }

                  return SizedBox(
                    height: 650,
                    width: double.infinity,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Positioned.fill(
                          child: CustomPaint(
                            painter: _SpiralPainter(),
                          ),
                        ),
                        _positionedCard(
                          left: 20,
                          top: 45,
                          width: _cardWidth(constraints.maxWidth),
                          step: steps[0],
                        ),
                        _positionedCard(
                          right: 20,
                          top: 185,
                          width: _cardWidth(constraints.maxWidth),
                          step: steps[1],
                        ),
                        _positionedCard(
                          left: constraints.maxWidth * 0.12,
                          top: 345,
                          width: _cardWidth(constraints.maxWidth),
                          step: steps[2],
                        ),
                        _positionedCard(
                          right: constraints.maxWidth * 0.08,
                          top: 490,
                          width: _cardWidth(constraints.maxWidth),
                          step: steps[3],
                        ),
                      ],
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

  static double _cardWidth(double width) {
    return math.min(350, (width - 70) / 2);
  }

  static Widget _positionedCard({
    double? left,
    double? right,
    required double top,
    required double width,
    required _ProcessStep step,
  }) {
    return Positioned(
      left: left,
      right: right,
      top: top,
      width: width,
      child: _ProcessCard(step: step),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFFE9EEFF),
            borderRadius: BorderRadius.circular(30),
          ),
          child: const Text(
            'HOW WE WORK',
            style: TextStyle(
              color: Color(0xFF4F7DF3),
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 2,
            ),
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Our Design Thinking Process',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Color(0xFF111827),
            fontSize: 36,
            height: 1.15,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 14),
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 620),
          child: Text(
            'Every great digital experience starts with an idea. '
            'Our process turns that idea into a meaningful solution.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF6B7280),
              fontSize: 15,
              height: 1.7,
            ),
          ),
        ),
      ],
    );
  }
}

class _ProcessStep {
  final String number;
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  const _ProcessStep({
    required this.number,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });
}

class _ProcessCard extends StatefulWidget {
  final _ProcessStep step;

  const _ProcessCard({required this.step});

  @override
  State<_ProcessCard> createState() => _ProcessCardState();
}

class _ProcessCardState extends State<_ProcessCard> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    final step = widget.step;

    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        transform: Matrix4.translationValues(0, isHovered ? -7 : 0, 0),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isHovered
                ? step.color.withOpacity(0.65)
                : const Color(0xFFE7E9EF),
          ),
          boxShadow: [
            BoxShadow(
              color: step.color.withOpacity(isHovered ? 0.16 : 0.07),
              blurRadius: isHovered ? 28 : 18,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Container(
                  width: 43,
                  height: 43,
                  decoration: BoxDecoration(
                    color: step.color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Icon(
                    step.icon,
                    color: step.color,
                    size: 23,
                  ),
                ),
                const Spacer(),
                Text(
                  step.number,
                  style: TextStyle(
                    color: step.color,
                    fontSize: 25,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            Text(
              step.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Color(0xFF111827),
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              step.description,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Color(0xFF6B7280),
                fontSize: 12,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MobileProcess extends StatelessWidget {
  const _MobileProcess();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (int i = 0; i < ProcessSection.steps.length; i++) ...[
          _ProcessCard(step: ProcessSection.steps[i]),
          if (i != ProcessSection.steps.length - 1)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Icon(
                Icons.south_rounded,
                color: ProcessSection.steps[i].color,
                size: 25,
              ),
            ),
        ],
      ],
    );
  }
}

class _SpiralPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(size.width * 0.20, size.height * 0.20)
      ..cubicTo(
        size.width * 0.48,
        size.height * 0.02,
        size.width * 0.83,
        size.height * 0.18,
        size.width * 0.78,
        size.height * 0.36,
      )
      ..cubicTo(
        size.width * 0.73,
        size.height * 0.53,
        size.width * 0.25,
        size.height * 0.36,
        size.width * 0.30,
        size.height * 0.61,
      )
      ..cubicTo(
        size.width * 0.34,
        size.height * 0.82,
        size.width * 0.80,
        size.height * 0.67,
        size.width * 0.78,
        size.height * 0.91,
      );

    final glowPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 12
      ..color = const Color(0xFF4F7DF3).withOpacity(0.09)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12);

    final linePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..shader = const LinearGradient(
        colors: [
          Color(0xFF4F7DF3),
          Color(0xFF35B8A5),
          Color(0xFFE88B72),
        ],
      ).createShader(
        Rect.fromLTWH(0, 0, size.width, size.height),
      );

    canvas.drawPath(path, glowPaint);
    canvas.drawPath(path, linePaint);

    final dotPaint = Paint()..color = const Color(0xFF4F7DF3);

    for (int i = 0; i < 18; i++) {
      final x = size.width * (0.08 + (i % 6) * 0.16);
      final y = size.height * (0.12 + (i ~/ 6) * 0.36);
      canvas.drawCircle(Offset(x, y), 2, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
