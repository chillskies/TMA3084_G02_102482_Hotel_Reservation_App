import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:geolocator/geolocator.dart';

class HotelLocation {
  final String name;
  final double latitude;
  final double longitude;

  HotelLocation({
    required this.name,
    required this.latitude,
    required this.longitude,
  });
}

class MapServices {
  Future<List<HotelLocation>> getHotels() async {
    final snapshot =
        await FirebaseFirestore.instance.collection('hotels').get();

    return snapshot.docs.map((doc) {
      final data = doc.data();

      return HotelLocation(
        name: data['name'] as String,
        latitude: (data['latitude'] as num).toDouble(),
        longitude: (data['longitude'] as num).toDouble(),
      );
    }).toList();
  }

  Future<Position> getCurrentLocation() async {
    final enabled = await Geolocator.isLocationServiceEnabled();

    if (!enabled) {
      throw Exception('Location services disabled');
    }

    var permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      throw Exception('Location permission denied');
    }

    return Geolocator.getCurrentPosition();
  }

  String findNearestHotel(
    double latitude,
    double longitude,
    List<HotelLocation> hotels,
  ) {
    if (hotels.isEmpty) {
      return 'No hotels available';
    }

    String nearestHotel = '';
    double shortestDistance = double.infinity;

    for (final hotel in hotels) {
      final distance = Geolocator.distanceBetween(
        latitude,
        longitude,
        hotel.latitude,
        hotel.longitude,
      );

      if (distance < shortestDistance) {
        shortestDistance = distance;
        nearestHotel = hotel.name;
      }
    }

    return nearestHotel;
  }
}