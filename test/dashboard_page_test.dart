import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:hotel_reservation_app/dashboard_page.dart';

void main() {
  group('Dashboard Page Tests', () {

    testWidgets(
      'Dashboard page loads successfully',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          const MaterialApp(
            home: DashboardPage(),
          ),
        );

        await tester.pumpAndSettle();

        expect(
          find.byType(DashboardPage),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'Hotel title exists',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          const MaterialApp(
            home: DashboardPage(),
          ),
        );

        await tester.pumpAndSettle();

        expect(
          find.text('Hotel Reservation App'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'Hotel banner image exists',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          const MaterialApp(
            home: DashboardPage(),
          ),
        );

        await tester.pumpAndSettle();

        expect(
          find.byType(Image),
          findsWidgets,
        );
      },
    );

    testWidgets(
      'AnimatedOpacity exists',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          const MaterialApp(
            home: DashboardPage(),
          ),
        );

        await tester.pumpAndSettle();

        expect(
          find.byType(AnimatedOpacity),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'AnimatedScale exists',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          const MaterialApp(
            home: DashboardPage(),
          ),
        );

        await tester.pumpAndSettle();

        expect(
          find.byType(AnimatedScale),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'Room view options exist',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          const MaterialApp(
            home: DashboardPage(),
          ),
        );

        await tester.pumpAndSettle();

        expect(
          find.text('City View'),
          findsOneWidget,
        );

        expect(
          find.text('Sea View'),
          findsOneWidget,
        );

        expect(
          find.text('No Preferences'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'Checkboxes exist',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          const MaterialApp(
            home: DashboardPage(),
          ),
        );

        await tester.pumpAndSettle();

        expect(
          find.byType(CheckboxListTile),
          findsWidgets,
        );
      },
    );
  });
}