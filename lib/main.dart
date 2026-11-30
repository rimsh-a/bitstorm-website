
import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'pages/landing_page.dart';

void main() {
  runApp(const BitstormApp());
}

class BitstormApp extends StatelessWidget {
  const BitstormApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bitstorm Solutions',
      theme: AppTheme.lightTheme,
      home: const LandingPage(),
    );
  }
}
