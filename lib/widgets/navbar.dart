
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class NavBar extends StatelessWidget {
  final Function(String) onNavigate;

  const NavBar({
    super.key,
    required this.onNavigate,
  });

  final List<String> menuItems = const [
    'Home',
    'WHO WE ARE',
    'WHAT WE DO',
    'Community & Values',
    'Career',
    'Blog',
    'LET’S TALK',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(
        horizontal: 7,
        vertical: 18,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1250),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isMobile = constraints.maxWidth < 850;

              return Row(
                children: [
                  const Text(
                    'Bitstorm',
                    style: TextStyle(
                      fontSize: 29,
                      fontWeight: FontWeight.w900,
                      color: AppTheme.navy,
                      letterSpacing: -1.5,
                    ),
                  ),
                  const Text(
                    '.',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primary,
                    ),
                  ),
                  const Spacer(),

                  if (isMobile)
                    PopupMenuButton<String>(
                      icon: const Icon(
                        Icons.menu,
                        size: 30,
                        color: AppTheme.navy,
                      ),
                      onSelected: onNavigate,
                      itemBuilder: (context) {
                        return menuItems.map((item) {
                          return PopupMenuItem<String>(
                            value: item,
                            child: Text(item),
                          );
                        }).toList();
                      },
                    )
                  else
                    Row(
                      children: menuItems.map((item) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 11,
                          ),
                          child: item == 'LET’S TALK'
    ? ElevatedButton(
        onPressed: () => onNavigate(item),
        style: ElevatedButton.styleFrom(
           backgroundColor: const Color(0xFFD97745),
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(
            horizontal: 22,
            vertical: 14,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        child: const Text(
          'LET’S TALK',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w800,
          ),
        ),
      )
    : TextButton(
        onPressed: () => onNavigate(item),
        child: Text(
          item,
          style: const TextStyle(
            color: AppTheme.navy,
            fontSize: 16,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
                        );
                      }).toList(),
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
