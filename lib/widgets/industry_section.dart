
import 'package:flutter/material.dart';

class IndustrySection extends StatefulWidget {
  const IndustrySection({super.key});

  @override
  State<IndustrySection> createState() => _IndustrySectionState();
}

class _IndustrySectionState extends State<IndustrySection> {
  int selectedIndex = 0;

  static const Color background = Color(0xFFF0F2F5);
  static const Color navy = Color(0xFF111827);
  static const Color muted = Color(0xFF737B89);
  static const Color accent = Color(0xFFD97745);
  static const Color lightOrange = Color(0xFFFFEEE5);

  final List<_Industry> industries = const [
    _Industry(
      title: 'Finance & Banking',
      subtitle: 'Smarter financial experiences',
      description:
          'We help financial institutions embrace digital transformation '
          'with secure, scalable and intelligent technology solutions. '
          'From digital banking to financial automation, we create '
          'experiences that make finance simpler.',
      services: [
        'FinTech Solutions',
        'Digital Banking',
        'Financial Automation',
        'Secure Platforms',
      ],
    ),
    _Industry(
      title: 'Education & E-Learning',
      subtitle: 'Reimagining the way we learn',
      description:
          'We build engaging digital learning environments that make '
          'education more accessible, interactive and effective. Our '
          'solutions connect learners, educators and institutions '
          'through innovative technology.',
      services: [
        'Learning Management Systems',
        'E-Learning Platforms',
        'Virtual Classrooms',
        'Educational Applications',
      ],
    ),
    _Industry(
      title: 'Metaverse & Virtual Reality',
      subtitle: 'Beyond the boundaries of reality',
      description:
          'We create immersive digital experiences that bring virtual '
          'worlds to life. By combining emerging technologies with '
          'creative thinking, we help businesses explore new ways '
          'to connect and interact.',
      services: [
        'Virtual Reality',
        'Augmented Reality',
        '3D Experiences',
        'Interactive Environments',
      ],
    ),
    _Industry(
      title: 'Retail & Consumer Goods',
      subtitle: 'Transforming digital commerce',
      description:
          'We empower retail businesses with modern digital platforms '
          'that improve customer experiences, simplify operations and '
          'support business growth in an increasingly connected world.',
      services: [
        'E-Commerce Solutions',
        'Retail Applications',
        'Digital Marketplaces',
        'Customer Experience',
      ],
    ),
    _Industry(
      title: 'AI Image Processing',
      subtitle: 'Turning images into intelligence',
      description:
          'We use artificial intelligence and advanced image processing '
          'to transform visual data into meaningful insights. Our '
          'technology helps businesses automate processes and '
          'discover new possibilities.',
      services: [
        'Computer Vision',
        'Image Recognition',
        'AI Automation',
        'Visual Analytics',
      ],
    ),
    _Industry(
      title: 'Entertainment & Media',
      subtitle: 'Creating experiences that connect',
      description:
          'We develop innovative digital experiences for the media '
          'and entertainment industry. From interactive platforms '
          'to engaging digital products, we help brands connect '
          'with audiences in meaningful ways.',
      services: [
        'Digital Media Platforms',
        'Entertainment Applications',
        'Interactive Experiences',
        'Content Solutions',
      ],
    ),
  ];

  void changeIndustry(int index) {
    if (index < 0 || index >= industries.length) return;

    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: background,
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
              _sectionHeading(),
              const SizedBox(height: 70),
              LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth < 760) {
                    return _mobileLayout();
                  }
                  return _desktopLayout();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionHeading() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 30,
              height: 3,
              color: accent,
            ),
            const SizedBox(width: 12),
            const Text(
              'OUR EXPERTISE',
              style: TextStyle(
                color: navy,
                fontSize: 12,
                fontWeight: FontWeight.w800,
                letterSpacing: 2.5,
              ),
            ),
          ],
        ),
        const SizedBox(height: 22),
        const Text(
          'Transforming Industries.',
          style: TextStyle(
            color: navy,
            fontSize: 44,
            fontWeight: FontWeight.w800,
            height: 1.15,
            letterSpacing: -1.5,
          ),
        ),
        const SizedBox(height: 15),
        const Text(
          'Driving innovation across industries through technology.',
          style: TextStyle(
            color: muted,
            fontSize: 16,
            height: 1.7,
          ),
        ),
      ],
    );
  }

  Widget _desktopLayout() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 5,
          child: _industryList(),
        ),
        const SizedBox(width: 75),
        Expanded(
          flex: 7,
          child: _detailsPanel(),
        ),
      ],
    );
  }

  Widget _mobileLayout() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _industryList(),
        const SizedBox(height: 45),
        _detailsPanel(),
      ],
    );
  }

  Widget _industryList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(bottom: 18, left: 5),
          child: Text(
            'EXPLORE INDUSTRIES',
            style: TextStyle(
              color: muted,
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.8,
            ),
          ),
        ),
        ...List.generate(industries.length, (index) {
          final isSelected = selectedIndex == index;
          final industry = industries[index];

          return MouseRegion(
            cursor: SystemMouseCursors.click,
            onEnter: (_) => changeIndustry(index),
            child: GestureDetector(
              onTap: () => changeIndustry(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 22,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? Colors.white
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: isSelected
                        ? const Color(0xFFE7EAF0)
                        : Colors.transparent,
                  ),
                ),
                child: Row(
                  children: [
                    Text(
                      (index + 1).toString().padLeft(2, '0'),
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(width: 18),
                    Expanded(
                      child: Text(
                        industry.title,
                        style: TextStyle(
                          color: isSelected ? navy : muted,
                          fontSize: 15,
                          fontWeight: isSelected
                              ? FontWeight.w800
                              : FontWeight.w500,
                        ),
                      ),
                    ),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      width: isSelected ? 25 : 0,
                      height: 2,
                      color: accent,
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _detailsPanel() {
    final industry = industries[selectedIndex];
    final number = (selectedIndex + 1).toString().padLeft(2, '0');

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 400),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      transitionBuilder: (child, animation) {
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.05, 0),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          ),
        );
      },
      child: _buildDetails(
        industry,
        number,
        key: ValueKey(selectedIndex),
      ),
    );
  }

  Widget _buildDetails(
    _Industry industry,
    String number, {
    required Key key,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 760;
        final numberFontSize = isMobile ? 100.0 : 190.0;
        final numberTop = isMobile ? -30.0 : -55.0;

        return Stack(
          key: key,
          clipBehavior: Clip.none,
          children: [
            Positioned(
              right: 0,
              top: numberTop,
              child: Text(
                number,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: numberFontSize,
                  fontWeight: FontWeight.w900,
                  height: 1,
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12),
                Text(
                  '$number / 06',
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 30),
                Text(
                  industry.subtitle,
                  style: const TextStyle(
                    color: muted,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  industry.title,
                  style: const TextStyle(
                    color: navy,
                    fontSize: 38,
                    fontWeight: FontWeight.w900,
                    height: 1.18,
                    letterSpacing: -1,
                  ),
                ),
                const SizedBox(height: 25),
                Container(
                  width: 60,
                  height: 4,
                  decoration: BoxDecoration(
                    color: accent,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                const SizedBox(height: 27),
                Text(
                  industry.description,
                  style: const TextStyle(
                    color: muted,
                    fontSize: 15,
                    height: 1.9,
                  ),
                ),
                const SizedBox(height: 38),
                const Text(
                  'WHAT WE OFFER',
                  style: TextStyle(
                    color: navy,
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.8,
                  ),
                ),
                const SizedBox(height: 22),
                ...industry.services.map((service) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 17),
                    child: Row(
                      children: [
                        Container(
                          width: 7,
                          height: 7,
                          decoration: const BoxDecoration(
                            color: accent,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 13),
                        Expanded(
                          child: Text(
                            service,
                            style: const TextStyle(
                              color: navy,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
                const SizedBox(height: 35),
                _navigation(),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _navigation() {
    final current = selectedIndex + 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              current.toString().padLeft(2, '0'),
              style: const TextStyle(
                color: Colors.black,
                fontSize: 13,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: current / industries.length,
                  minHeight: 3,
                  backgroundColor: const Color(0xFFD9DDE4),
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    accent,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              '06',
              style: TextStyle(
                color: Colors.black,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 25),
        Row(
          children: [
            _navigationButton(
              icon: Icons.arrow_back,
              onTap: () => changeIndustry(selectedIndex - 1),
              enabled: selectedIndex > 0,
            ),
            const SizedBox(width: 12),
            _navigationButton(
              icon: Icons.arrow_forward,
              onTap: () => changeIndustry(selectedIndex + 1),
              enabled: selectedIndex < industries.length - 1,
            ),
            const SizedBox(width: 18),
            const Text(
              'EXPLORE MORE',
              style: TextStyle(
                color: muted,
                fontSize: 10,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.5,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _navigationButton({
    required IconData icon,
    required VoidCallback onTap,
    required bool enabled,
  }) {
    return MouseRegion(
      cursor: enabled
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      child: GestureDetector(
        onTap: enabled ? onTap : null,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 43,
          height: 43,
          decoration: BoxDecoration(
            color: enabled ? navy : const Color(0xFFE8EBF0),
            borderRadius: BorderRadius.circular(50),
          ),
          child: Icon(
            icon,
            color: enabled ? Colors.white : muted,
            size: 17,
          ),
        ),
      ),
    );
  }
}

class _Industry {
  final String title;
  final String subtitle;
  final String description;
  final List<String> services;

  const _Industry({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.services,
  });
}
