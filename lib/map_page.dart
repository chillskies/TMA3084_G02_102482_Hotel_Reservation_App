import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:geolocator/geolocator.dart';

class MapPage extends StatefulWidget {
  final bool enableFirestore;

  const MapPage({
    super.key,
    this.enableFirestore = true,
    });

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  List<Marker> hotelMarkers = [];

  @override
  void initState() {
    super.initState();

    if (widget.enableFirestore) {
      loadHotels();
    }
  }

  Future<void> loadHotels() async {
    final snapshot =
        await FirebaseFirestore.instance.collection('hotels').get();

    setState(() {
      hotelMarkers =
          snapshot.docs.map((doc) {
            return Marker(
              point: LatLng(
                doc['latitude'],
                doc['longitude'],
              ),
              width: 80,
              height: 80,
              child: Tooltip(
                message: doc['name'],
                textStyle: const TextStyle(
                  fontFamily: 'serif',
                  color: Color(0xFFEFDECD),
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF604930),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.location_on,
                  color: Color(0xFF780606),
                  size: 40,
                ),
              ),
            );
          }).toList();
    });
  }

  Future<void> locateMe() async {
    bool serviceEnabled =
        await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      if(!mounted) return;
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Location services disabled',
          ),
        ),
      );
      return;
    }

    LocationPermission permission =
        await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission =
          await Geolocator.requestPermission();
    }

    if (permission ==
            LocationPermission.denied ||
        permission ==
            LocationPermission.deniedForever) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content:
              Text('Location permission denied'),
        ),
      );
      return;
    }

    Position position =
        await Geolocator.getCurrentPosition();

    final hotels =
        await FirebaseFirestore.instance
            .collection('hotels')
            .get();

    String nearestHotel = '';
    double shortestDistance = double.infinity;

    for (var doc in hotels.docs) {
      double distance =
          Geolocator.distanceBetween(
        position.latitude,
        position.longitude,
        doc['latitude'],
        doc['longitude'],
      );

      if (distance < shortestDistance) {
        shortestDistance = distance;
        nearestHotel = doc['name'];
      }
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Nearest Hotel: $nearestHotel',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF604930),
        foregroundColor: const Color(0xFFEFDECD),
        title: const Text(
          'Hotel Map',
          style: TextStyle(
            fontFamily: 'serif',
            color: Color(0xFFEFDECD),
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(
          color: Color(0xFFEFDECD),
        ),
      ),

      backgroundColor: const Color(0xFFEFDECD),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF604930),
        foregroundColor: const Color(0xFFEFDECD),
        tooltip: 'Locate Me',
        onPressed: locateMe,
        child: const Icon(
          Icons.my_location),
      ),

      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Card(
          elevation: 10,
          color: const Color(0xFFEFDECD),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: FlutterMap(
              options: MapOptions(
                initialCenter: LatLng(
                1.46847,
                110.4289,
                ),
                initialZoom: 16,
              ),
              children: [
                TileLayer(
                  urlTemplate:
                  'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                ),

                MarkerLayer(
                  markers: [
                    
                    Marker(
                      point: LatLng(1.46847, 110.4289),
                      width: 80,
                      height: 80,
                      child: Tooltip(
                        message: 'FCSIT UNIMAS',
                        textStyle: const TextStyle(
                          fontFamily: 'serif',
                          color: Color(0xFFEFDECD),
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF604930),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.school,
                          color: Color(0xFF604930),
                          size: 45,
                        ),
                      ),
                    ),
                    ...hotelMarkers,
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}