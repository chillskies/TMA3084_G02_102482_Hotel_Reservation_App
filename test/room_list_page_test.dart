import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/room_list_page.dart';

void main() {
  Widget createPage() {
    return MaterialApp(
      home: RoomListPage(
        adults: 2,
        children: 1,
        extras: const ['Breakfast'],
        roomView: 'Sea View',
        checkInDate: DateTime(2026, 12, 20),
        checkOutDate: DateTime(2026, 12, 22),
        hotelId: 'hotel001',
      ),
    );
  }

  testWidgets(
    'Room list page loads successfully',
    (WidgetTester tester) async {
      await tester.pumpWidget(createPage());

      expect(
        find.text('Choose Your Room'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'King Room is displayed',
    (WidgetTester tester) async {
      await tester.pumpWidget(createPage());

      expect(
        find.text('King Room'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'Double Bed Room is displayed',
    (WidgetTester tester) async {
      await tester.pumpWidget(createPage());

      expect(
        find.text('Double Bed Room'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'Family Room is displayed',
    (WidgetTester tester) async {
      await tester.pumpWidget(createPage());

      expect(
        find.text('Family Room'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'ExpansionTiles exist',
    (WidgetTester tester) async {
      await tester.pumpWidget(createPage());

      expect(
        find.byType(ExpansionTile),
        findsNWidgets(3),
      );
    },
  );

  testWidgets(
    'Cards are displayed',
    (WidgetTester tester) async {
      await tester.pumpWidget(createPage());

      expect(
        find.byType(Card),
        findsNWidgets(3),
      );
    },
  );

  testWidgets(
    'King Room expansion shows bed information',
    (WidgetTester tester) async {
      await tester.pumpWidget(createPage());

      await tester.tap(find.text('King Room'));
      await tester.pumpAndSettle();

      expect(
        find.textContaining('Bed Information'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'Select button appears when room expanded',
    (WidgetTester tester) async {
      await tester.pumpWidget(createPage());

      await tester.tap(find.text('Family Room'));
      await tester.pumpAndSettle();

      expect(
        find.text('Select'),
        findsWidgets,
      );
    },
  );
}