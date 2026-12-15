import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:hotel_reservation_app/map_services.dart';
import 'package:hotel_reservation_app/map_page.dart';
void main() {
  late MapServices mapServices;

  setUp(() {
    mapServices = MapServices();
  });

  group('Map Page Tests', () {

    test('Test 1: Hotel location data is stored correctly', () {
      final hotel = HotelLocation(
        name: 'Hotel A',
        latitude: 1.46847,
        longitude: 110.4289,
      );

      expect(hotel.name, 'Hotel A');
      expect(hotel.latitude, 1.46847);
      expect(hotel.longitude, 110.4289);
    });

    test('Test 2: Nearest hotel is identified correctly', () {
      final hotels = [
        HotelLocation(
          name: 'Hotel A',
          latitude: 1.46847,
          longitude: 110.4289,
        ),
        HotelLocation(
          name: 'Hotel B',
          latitude: 1.5500,
          longitude: 110.3500,
        ),
        HotelLocation(
          name: 'Hotel C',
          latitude: 1.6000,
          longitude: 110.4000,
        ),
      ];

      final nearestHotel = mapServices.findNearestHotel(
        1.46847,
        110.4289,
        hotels,
      );

      expect(nearestHotel, 'Hotel A');
    });

    test('Test 3: Nearest hotel changes with user location', () {
      final hotels = [
        HotelLocation(
          name: 'Hotel A',
          latitude: 1.46847,
          longitude: 110.4289,
        ),
        HotelLocation(
          name: 'Hotel B',
          latitude: 1.5500,
          longitude: 110.3500,
        ),
      ];

      final nearestHotel = mapServices.findNearestHotel(
        1.5500,
        110.3500,
        hotels,
      );

      expect(nearestHotel, 'Hotel B');
    });

    test('Test 4: Empty hotel list is handled correctly', () {
      final nearestHotel = mapServices.findNearestHotel(
        1.46847,
        110.4289,
        [],
      );

      expect(nearestHotel, 'No hotels available');
    });

    test('Test 5: Single hotel is identified correctly', () {
      final hotels = [
        HotelLocation(
          name: 'Hotel A',
          latitude: 1.46847,
          longitude: 110.4289,
        ),
      ];

      final nearestHotel = mapServices.findNearestHotel(
        1.5000,
        110.4000,
        hotels,
      );

      expect(nearestHotel, 'Hotel A');
    });

    testWidgets('TC06 - Map Page displays correct title',
    (WidgetTester tester) async {

      await tester.pumpWidget(
        const MaterialApp(
          home: MapPage(
            enableFirestore: false,
          ),
        ),
      );

      expect(find.text('Hotel Map'), findsOneWidget);
    });

    testWidgets('TC07 - Locate Me button is displayed',
    (WidgetTester tester) async {

      await tester.pumpWidget(
        const MaterialApp(
          home: MapPage(
            enableFirestore: false,
          ),
        ),
      );

      expect(find.byIcon(Icons.my_location), findsOneWidget);

      expect(find.byType(FloatingActionButton),
      findsOneWidget,
      );
    });

    testWidgets('TC08 - FlutterMap widget is displayed',
    (WidgetTester tester) async {

      await tester.pumpWidget(
        const MaterialApp(
          home: MapPage(
            enableFirestore: false,
          ),
        ),
      );

      expect(find.byType(FlutterMap), findsOneWidget,);
    });
  });
}