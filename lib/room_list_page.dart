import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class RoomItem {
  String name;
  String details;
  String bedInfo;
  String imageUrl;
  bool isExpanded;
  RoomItem({
    required this.name,
    required this.details,
    required this.bedInfo,
    required this.imageUrl,
    this.isExpanded = false,
  });
}

class RoomListPage extends StatefulWidget {

  final int adults;
  final int children;
  final List<String> extras;
  final String roomView;
  final DateTime checkInDate;
  final DateTime checkOutDate;
  final String hotelId;

  const RoomListPage({
    super.key,
    required this.adults,
    required this.children,
    required this.extras,
    required this.roomView,
    required this.checkInDate,
    required this.checkOutDate,
    required this.hotelId,});

  @override
  State<RoomListPage> createState() => _RoomListPageState();
}

class _RoomListPageState extends State<RoomListPage> {
  bool titleAnimated = false;
  Future<void> saveReservation(
    String roomType,
    int adults,
    int children,
    List<String> extras,
    String roomView,
    DateTime checkInDate,
    DateTime checkOutDate,
    String hotelId,
    ) async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      throw Exception('Please log in before booking.');
    }
    
    final firestore = FirebaseFirestore.instance;

    final reservationRef = firestore.collection('reservations').doc();

    final reservationId = reservationRef.id;

    await reservationRef.set({
      'reservationId': reservationId,
      'userId': user.uid,
      'hotelId': 'hotel001',
      'roomType': roomType,
      'adults': adults,
      'children': children,
      'extras': extras,
      'roomView': roomView,
      'status': 'confirmed',
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
  List<RoomItem> rooms = [
    RoomItem(
      name: "King Room",
      details: "Large bed, free breakfast, sea view",
      bedInfo: "1 King Bed",
      imageUrl: "https://images.unsplash.com/photo-1600585154340-be6161a56a0c",
    ),
    RoomItem(
      name: "Double Bed Room",
      details: "Two beds, city view, balcony",
      bedInfo: "2 Single Beds",
      imageUrl: "https://images.unsplash.com/photo-1560448204-e02f11c3d0e2",
    ),
    RoomItem(
      name: "Family Room",
      details: "Two bedrooms, living room, kitchen",
      bedInfo: "2 Queen Beds + Sofa Bed",
      imageUrl: "https://images.unsplash.com/photo-1600585154340-be6161a56a0c",
    ),
  ];

  @override
    void initState() {
      super.initState();

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          setState(() {
            titleAnimated = true;
          });
        }
      });
    }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: AnimatedScale(
          duration: const Duration(seconds: 2),
          scale: titleAnimated ? 1.0 : 0.0,
          child: const Text(
            "Choose Your Room",
            style: TextStyle(
              fontFamily: 'serif',
              color: Color(0xFFEFDECD),
            ),
          ),  
        ),
        backgroundColor: const Color(0xFF604930),
        centerTitle: true,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              'assets/images/hotel_background.jpeg',
            ),
            fit: BoxFit.cover,
          ),
        ),
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: rooms.map((room) {
            return Card(
              shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              elevation: 5,
              margin: const EdgeInsets.symmetric(vertical: 10),
              child: ExpansionTile(
                initiallyExpanded: room.isExpanded,
                  onExpansionChanged: (expanded) {
                  setState(() {
                    room.isExpanded = expanded;
                  });
                },
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    room.imageUrl,
                    width: 120,
                    height: 80,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.hotel,
                        size: 80,
                        color: Color(0xFF604930),
                      );
                    },
                  ),
                ),
                title: Text(
                  room.name,
                  style: const TextStyle(
                    fontFamily: 'serif',
                    fontWeight: FontWeight.bold, color: Color(0xFF604930)),
                ),
                subtitle: Text(
                  room.details,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    color: Color(0xFFEFDECD),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Bed Information: ${room.bedInfo}",
                          style: const TextStyle(
                            fontFamily: 'serif',
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF604930)
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(room.details),
                        const SizedBox(height: 15),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF604930),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)
                              ),
                            ),
                            onPressed: () async {
                              try {
                                await saveReservation(
                                  room.name,
                                  widget.adults,
                                  widget.children,
                                  widget.extras,
                                  widget.roomView,
                                  widget.checkInDate,
                                  widget.checkOutDate,
                                  widget.hotelId,
                                  );

                                if (!context.mounted) return;
                                
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content:Text("${room.name} Reserved Successfully!"),
                                    backgroundColor: Colors.green,
                                    ),
                                );
                              } catch (e) {
                                if (!context.mounted) return;

                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Reservation failed: $e'),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                              }
                            },
                            child: const Text("Select", style: TextStyle(fontFamily: 'serif', color: Color(0xFFEFDECD),),
                          ),
                        ),
                      )],
                    ),
                  ),
              ],
            ),
          );  
        }).toList(),
      ),
    ));
  }
}

