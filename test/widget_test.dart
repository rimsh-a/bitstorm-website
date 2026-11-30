// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:bitstorm_website/main.dart';
import 'package:bitstorm_website/pages/about_page.dart';
import 'package:bitstorm_website/pages/blog_page.dart';
import 'package:bitstorm_website/pages/career_page.dart';
import 'package:bitstorm_website/pages/community_values_page.dart';
import 'package:bitstorm_website/pages/blog_page.dart';
import 'package:bitstorm_website/pages/contact_page.dart';

void main() {
  testWidgets('homepage presents Bitstorm services', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const BitstormApp());
    await tester.pump(const Duration(milliseconds: 1200));

    expect(
      find.text('Empower your business\nwith Bitstorm Solutions.'),
      findsOneWidget,
    );
    expect(find.text('WHO WE ARE'), findsNWidgets(2));
    expect(find.text('WHAT WE DO'), findsOneWidget);
    expect(find.text('Community & Values'), findsOneWidget);
    expect(find.text('Game Development'), findsOneWidget);
  });

  testWidgets('homepage fits a mobile viewport', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const BitstormApp());
    await tester.pump(const Duration(milliseconds: 1200));

    expect(tester.takeException(), isNull);
  });

  testWidgets('About page carousel and backgrounds fit mobile', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const MaterialApp(home: AboutPage()));
    await tester.pump(const Duration(milliseconds: 1200));

    expect(find.byKey(const ValueKey('about-hero-carousel')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Community & Values has a separate mobile page', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const BitstormApp());
    await tester.pump(const Duration(milliseconds: 1200));
    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Community & Values').last);
    await tester.pumpAndSettle();

    expect(find.byType(CommunityValuesPage), findsOneWidget);
    expect(find.text('Work together\nfor success.'), findsOneWidget);
    expect(find.text('Culture & Lifestyle'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Career opens as a local page on mobile', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const BitstormApp());
    await tester.pump(const Duration(milliseconds: 1200));
    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Career').last);
    await tester.pumpAndSettle();

    expect(find.byType(CareerPage), findsOneWidget);
    expect(find.text('Start your career\nat Bitstorm.'), findsOneWidget);
    expect(find.text('Innovation'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Contact hero uses a single full background on mobile', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const MaterialApp(home: ContactPage()));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('contact-hero-background')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Blog opens as a local page on mobile', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const BitstormApp());
    await tester.pump(const Duration(milliseconds: 1200));
    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Blog').last);
    await tester.pumpAndSettle();

    expect(find.byType(BlogPage), findsOneWidget);
    expect(find.text('We always think.'), findsOneWidget);
    expect(find.text('LATEST INSIGHTS'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Blog story cards open local details', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const MaterialApp(home: BlogPage()));
    await tester.pumpAndSettle();
    final readStory = find.text('Read story').first;
    await tester.ensureVisible(readStory);
    await tester.tap(readStory);
    await tester.pumpAndSettle();

    expect(
      find.text(
        'Why “Smart” AI Isn’t Always Useful, But Practical AI Always Wins',
      ),
      findsOneWidget,
    );
    expect(find.text('Start with a human problem'), findsOneWidget);
    expect(find.text('RELATED ARTICLES'), findsOneWidget);
    expect(find.text('Contact Us'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
