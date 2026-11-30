
import 'package:flutter/material.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  static const Color background = Color(0xFF111827);
  static const Color accent = Color(0xFFB5D94A);
  static const Color white = Color(0xFFFFFFFF);
  static const Color muted = Color(0xFFA7AFBD);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: background,
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 75,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth < 750) {
                    return _mobileFooter();
                  }
                  return _desktopFooter();
                },
              ),

              const SizedBox(height: 65),

              Container(
                height: 1,
                color: Colors.white.withValues(alpha: 0.15),
              ),

              const SizedBox(height: 25),

              LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth < 600) {
                    return const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '© 2026 Bitstorm Solutions. All rights reserved.',
                          style: TextStyle(
                            color: muted,
                            fontSize: 12,
                          ),
                        ),
                        SizedBox(height: 15),
                        Text(
                          'Built for a digital future.',
                          style: TextStyle(
                            color: accent,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    );
                  }

                  return const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '© 2026 Bitstorm Solutions. All rights reserved.',
                        style: TextStyle(
                          color: muted,
                          fontSize: 12,
                        ),
                      ),
                      Text(
                        'Built for a digital future.',
                        style: TextStyle(
                          color: accent,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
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

  Widget _desktopFooter() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: _brandColumn(),
        ),
        const SizedBox(width: 55),
        Expanded(
          child: _linkColumn(
            'QUICK LINKS',
            [
              'Home',
              'Who We Are',
              'What We Do',
              'Community and Values',
              'Career',
              'Blogs',
              'Contact',
            ],
          ),
        ),
        const SizedBox(width: 25),
        Expanded(
          child: _linkColumn(
            'OUR SERVICES',
            [
              'Web Development',
              'Mobile App Development',
              'UI/UX Design',
              'AI Solutions',
              'Digital Transformation',
            ],
          ),
        ),
        const SizedBox(width: 25),
        Expanded(
          child: _contactColumn(),
        ),
      ],
    );
  }

  Widget _mobileFooter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _brandColumn(),
        const SizedBox(height: 50),
        _linkColumn(
          'QUICK LINKS',
          [
            'Home',
              'Who We Are',
              'What We Do',
              'Community and Values',
              'Career',
              'Blogs',
              'Contact',
          ],
        ),
        const SizedBox(height: 40),
        _linkColumn(
          'OUR SERVICES',
          [
            'Web Development',
            'Mobile App Development',
            'UI/UX Design',
            'AI Solutions',
            'Digital Transformation',
          ],
        ),
        const SizedBox(height: 40),
        _contactColumn(),
      ],
    );
  }

  Widget _brandColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'bitstorm',
          style: TextStyle(
            color: white,
            fontSize: 36,
            fontWeight: FontWeight.w900,
            letterSpacing: -1.8,
          ),
        ),
        const Text(
          'SOLUTIONS',
          style: TextStyle(
            color: accent,
            fontSize: 10,
            fontWeight: FontWeight.w900,
            letterSpacing: 4,
          ),
        ),
        const SizedBox(height: 25),
        const Text(
          'We transform ideas into powerful digital '
          'experiences through technology, creativity '
          'and innovation.',
          style: TextStyle(
            color: muted,
            fontSize: 14,
            height: 1.8,
          ),
        ),
        const SizedBox(height: 28),
        Row(
          children: [
            _socialButton(Icons.facebook),
            const SizedBox(width: 12),
            _socialButton(Icons.camera_alt_outlined),
            const SizedBox(width: 12),
            _socialButton(Icons.business_center_outlined),
          ],
        ),
      ],
    );
  }

  Widget _linkColumn(String heading, List<String> links) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          heading,
          style: const TextStyle(
            color: white,
            fontSize: 12,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 25),
        ...links.map(
          (link) => Padding(
            padding: const EdgeInsets.only(bottom: 17),
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: Text(
                link,
                style: const TextStyle(
                  color: muted,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _contactColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'GET IN TOUCH',
          style: TextStyle(
            color: white,
            fontSize: 12,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 25),
        _contactItem(
          Icons.email_outlined,
          'Email',
          'info@bitstormsolutions.com',
        ),
        const SizedBox(height: 22),
        _contactItem(
          Icons.language,
          'Website',
          'bitstormsolutions.com',
        ),
        const SizedBox(height: 22),
        _contactItem(
          Icons.location_on_outlined,
          'Location',
          'Pakistan',
        ),
      ],
    );
  }

  Widget _contactItem(
    IconData icon,
    String label,
    String value,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          color: accent,
          size: 19,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: muted,
                  fontSize: 11,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                value,
                style: const TextStyle(
                  color: white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _socialButton(IconData icon) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.2),
        ),
        borderRadius: BorderRadius.circular(50),
      ),
      child: Icon(
        icon,
        color: white,
        size: 17,
      ),
    );
  }
}
