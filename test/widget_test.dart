import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sidds_kitchen/screens/search_screen.dart';
import 'package:sidds_kitchen/screens/favorites_screen.dart';

void main() {
  testWidgets('Search field is displayed', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SearchScreen(),
        ),
      ),
    );

    expect(find.byType(TextField), findsOneWidget);
    expect(find.byIcon(Icons.search), findsOneWidget);
  });

  testWidgets('User can enter a meal name', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SearchScreen(),
        ),
      ),
    );

    await tester.enterText(
      find.byType(TextField),
      'Chicken',
    );

    expect(find.text('Chicken'), findsOneWidget);
  });

  testWidgets('Empty favorites message is displayed', (tester) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: FavoritesScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(
      find.text('No favorite meals yet'),
      findsOneWidget,
    );
  });
}