import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/room_list_page.dart';

void main() {
  testWidgets(
    'Room page loads',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: RoomListPage(
            adults: 2,
            children: 1,
            extras: ['Breakfast', 'Parking'],
            roomView: 'Sea View',
            checkInDate: DateTime(2026, 12, 20),
            checkOutDate: DateTime(2026, 12, 22),
            hotelId: 'hotel001',
          ),
        ),
      );

      await tester.pumpAndSettle();
      
      expect(
        find.text("Select Your Room"),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'Contains room types',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: RoomListPage(
            adults: 2,
            children: 1,
            extras: ['Breakfast', 'Parking'],
            roomView: 'Sea View',
            checkInDate: DateTime(2026, 12, 20),
            checkOutDate: DateTime(2026, 12, 22),
            hotelId: 'hotel001',
          ),
        ),
      );

      expect(
        find.text("King Room"),
        findsOneWidget,
      );

      expect(
        find.text("Double Bed Room"),
        findsOneWidget,
      );

      expect(
        find.text("Family Room"),
        findsOneWidget,
      );
    },
  );
}