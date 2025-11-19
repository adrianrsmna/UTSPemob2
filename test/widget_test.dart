import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:horrorflix/main.dart';
import 'package:horrorflix/providers/favorite_provider.dart';

void main() {
  testWidgets('HorrorFlix app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (context) => FavoriteProvider(),
        child: const HorrorFlixApp(),
      ),
    );

    // Verify that the app title 'HorrorFlix' is displayed.
    expect(find.text('HorrorFlix'), findsOneWidget);

    // Verify that the tagline is displayed.
    expect(find.text('Discover spine-chilling movies'), findsOneWidget);

    // Verify that the bottom navigation bar has 3 items.
    expect(find.byIcon(Icons.home), findsOneWidget);
    expect(find.byIcon(Icons.favorite), findsOneWidget);
    expect(find.byIcon(Icons.person), findsOneWidget);
  });

  testWidgets('Bottom navigation test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (context) => FavoriteProvider(),
        child: const HorrorFlixApp(),
      ),
    );

    // Tap the Favorites tab.
    await tester.tap(find.byIcon(Icons.favorite));
    await tester.pumpAndSettle();

    // Verify that we're on the Favorites screen.
    expect(find.text('My Favorites'), findsOneWidget);

    // Tap the Profile tab.
    await tester.tap(find.byIcon(Icons.person));
    await tester.pumpAndSettle();

    // Verify that we're on the Profile screen.
    expect(find.text('Profile'), findsOneWidget);

    // Tap the Home tab to go back.
    await tester.tap(find.byIcon(Icons.home));
    await tester.pumpAndSettle();

    // Verify that we're back on the Home screen.
    expect(find.text('HorrorFlix'), findsOneWidget);
  });

  testWidgets('Category filter test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (context) => FavoriteProvider(),
        child: const HorrorFlixApp(),
      ),
    );

    // Wait for the app to load.
    await tester.pumpAndSettle();

    // Verify that category filters are displayed.
    expect(find.text('All'), findsOneWidget);
    expect(find.text('Supernatural'), findsOneWidget);
    expect(find.text('Psychological'), findsOneWidget);
    expect(find.text('Thriller'), findsOneWidget);
  });

  testWidgets('Favorite provider test', (WidgetTester tester) async {
    final favoriteProvider = FavoriteProvider();

    // Test adding a favorite.
    expect(favoriteProvider.isFavorite('1'), false);
    favoriteProvider.toggleFavorite('1');
    expect(favoriteProvider.isFavorite('1'), true);

    // Test removing a favorite.
    favoriteProvider.toggleFavorite('1');
    expect(favoriteProvider.isFavorite('1'), false);
  });
}