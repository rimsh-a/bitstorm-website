
import 'package:flutter/material.dart';

class WaitingSection extends StatelessWidget {
  const WaitingSection({super.key});

  static const Color navy = Color(0xFF111827);
  static const Color accent = Color(0xFFD97745);
  static const Color muted = Color(0xFF737B89);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/waiting.jpg'),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              navy.withOpacity(0.8),
              navy.withOpacity(0.15),
              navy.withOpacity(0.20),
            ],
          ),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 110,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isMobile = constraints.maxWidth < 700;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 32,
                          height: 3,
                          color: accent,
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          'LET’S CREATE SOMETHING',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 2,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 35),

                    Text(
                      'We’ve Been',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: isMobile ? 43 : 76,
                        fontWeight: FontWeight.w900,
                        height: 1.05,
                        letterSpacing: -3,
                      ),
                    ),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Flexible(
                          child: Text(
                            'Waiting for You!',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: isMobile ? 43 : 76,
                              fontWeight: FontWeight.w900,
                              height: 1.05,
                              letterSpacing: -3,
                            ),
                          ),
                        ),

                        if (!isMobile) ...[
                          const SizedBox(width: 20),
                          Container(
                            width: 65,
                            height: 65,
                            decoration: const BoxDecoration(
                              color: accent,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.arrow_outward,
                              color: Colors.white,
                              size: 32,
                            ),
                          ),
                        ],
                      ],
                    ),

                    const SizedBox(height: 35),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 4,
                          height: 75,
                          decoration: BoxDecoration(
                            color: accent,
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),

                        const SizedBox(width: 20),

                        Expanded(
                          child: Text(
                            'Add the best talent on the market, '
                            'agile skilled management and seamless '
                            'involvement to your business.',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.90),
                              fontSize: isMobile ? 15 : 18,
                              height: 1.8,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 45),

                    Align(
                      alignment: Alignment.centerLeft,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const ContactPage(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: accent,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 22,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'LET’S TALK',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 1.5,
                              ),
                            ),
                            SizedBox(width: 25),
                            Icon(
                              Icons.arrow_forward,
                              size: 19,
                              color: Colors.white,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 75),

                    Container(
                      width: double.infinity,
                      height: 1,
                      color: Colors.white.withOpacity(0.35),
                    ),

                    const SizedBox(height: 25),

                    Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      runSpacing: 12,
                      children: [
                        const Text(
                          'LET’S BUILD THE FUTURE TOGETHER.',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.3,
                          ),
                        ),

                        if (!isMobile)
                          const Text(
                            'BITSTORM SOLUTIONS',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1.5,
                            ),
                          ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

// TEMPORARY CONTACT PAGE

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: WaitingSection.navy,
      appBar: AppBar(
        backgroundColor: WaitingSection.navy,
        elevation: 0,
        iconTheme: const IconThemeData(
          color: Colors.white,
        ),
        title: const Text(
          'Contact Us',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: const Center(
        child: Text(
          'Contact Page',
          style: TextStyle(
            color: Colors.white,
            fontSize: 32,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }
}
