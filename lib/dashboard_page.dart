import 'package:flutter/material.dart';
import 'room_list_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  bool showBanner = false;
  bool titleAnimated = false;
  DateTime? checkInDate;
  DateTime? checkOutDate;
  double adults = 1;
  double children = 0;
  Map<String, bool> extras = {
    'Breakfast': false,
    'Airport Pickup': false,
    'Spa Access': false,
  };
  String roomView = 'City View';

  Future<void> pickCheckInDate() async {
    // Open the date picker dialog when tapped
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: checkInDate ?? DateTime.now(), // Default to today if none selected
      firstDate: DateTime(2000), // Minimum selectable date
      lastDate: DateTime(2100),  // Maximum selectable date
    );
    if (picked != null) {
      setState(() {
        checkInDate = picked; // Save the selected date
      });
    }
  }



  Future<void> pickCheckOutDate() async {
    // Open the date picker dialog when tapped
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: checkOutDate ?? DateTime.now(), // Default to today if none selected
      firstDate: checkInDate ?? DateTime.now(), // Minimum is check-in  selected date
      lastDate: DateTime(2100),  // Maximum selectable date
    );
    if (picked != null) {
      setState(() {
        checkOutDate = picked; // Save the selected date
      });
  }
}

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {
          showBanner = true;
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
          duration: const Duration(seconds: 1),
          scale: titleAnimated ? 1.0 : 0.0,
          child: const Text(
            "Hotel Reservation App",
            style: TextStyle(
              fontFamily: 'serif',
              color: Color(0xFFEFDECD),
            ),
          ),
        ),
        backgroundColor: Color(0xFF604930),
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
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Hotel Image
                AnimatedOpacity(
                  opacity: showBanner ? 1.0 : 0.0,
                  duration: const Duration(seconds: 2),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      'assets/images/hotel.jpg',
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Reservation Card
                Card(
                  color: Color(0xFFEFDECD),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  elevation: 8,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Reservation Details",
                          style: TextStyle(
                            fontFamily: 'serif',
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF604930),
                          ),
                        ),
                        const SizedBox(height: 15),

                        // Check-in Date
                        ListTile(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          tileColor: Color(0xFFEFDECD),
                          leading: const Icon(Icons.calendar_today,
                              color: Color(0xFF604930)),
                          title: Text(checkInDate == null
                              ? "Select Check-in Date"
                              : "Check-in: ${checkInDate!.day}/${checkInDate!.month}/${checkInDate!.year}"
                          ),
                            onTap: pickCheckInDate,
                        ),
                         SizedBox(height: 10),

                        // Check-out Date
                        ListTile(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          tileColor: Color(0xFFEFDECD),
                          leading: const Icon(Icons.calendar_today,
                              color: Color(0xFF604930)),
                          title: Text(checkOutDate == null
                              ? "Select Check-out Date"
                              : "Check-out: ${checkOutDate!.day}/${checkOutDate!.month}/${checkOutDate!.year}"
                          ),
                          onTap: pickCheckOutDate,
                        ),
                        const SizedBox(height: 20),

                        // Adults Slider
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Adults: ${adults.toInt()}",
                                style: const TextStyle(
                                  fontFamily: 'serif',
                                    color: Color(0xFF604930))),
                            Slider(
                              activeColor: const Color(0xFF604930),
                              value: adults,
                              min: 1,
                              max: 5,
                              divisions: 4,
                              label: adults.toInt().toString(),
                              onChanged: (value) {
                                setState(() => adults = value);
                              },
                            ),
                          ],
                        ),

                        // Children Slider
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Children: ${children.toInt()}",
                                style: const TextStyle(
                                  fontFamily: 'serif',
                                    color: Color(0xFF604930))),
                            Slider(
                              activeColor: const Color(0xFF604930),
                              value: children,
                              min: 0,
                              max: 5,
                              divisions: 5,
                              label: children.toInt().toString(),
                              onChanged: (value) {
                                setState(() => children = value);
                              },
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        // Extras Checkboxes
                        const Text("Extras",
                            style: TextStyle(
                              fontFamily: 'serif',
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF604930))),
                        Column(
                          children: extras.keys.map((extra) {
                            return CheckboxListTile(
                              title: Text(extra),
                              activeColor: const Color(0xFF604930),
                              value: extras[extra],
                              onChanged: (bool? val) {
                                setState(() => extras[extra] = val!);
                              },
                            );
                          }).toList(),
                        ),

                        const SizedBox(height: 10),

                        // Room View Radio buttons
                        const Text("Room View",
                            style: TextStyle(
                              fontFamily: 'serif',
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF604930))),
                        RadioGroup<String>(
                          groupValue: roomView,
                          onChanged: (value) {
                            setState((){
                              roomView = value!;
                            });
                          },
                          child: Column(
                            children: ['City View', 'Sea View', 'No Preferences']
                              .map(
                                (view) => RadioListTile<String>(
                                  title: Text(view),
                                  activeColor: const Color(0xFF604930),
                                  value: view,
                                ),
                              )
                              .toList(),
                          ),
                        ),

                        const SizedBox(height: 20),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              backgroundColor: const Color(0xFF604930),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15)),
                            ),
                            child: const Text(
                              "Next",
                              style: TextStyle(fontFamily: 'serif', fontSize: 18, color: Color(0xFFEFDECD)),
                            ),
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text("Reservation Info Saved!")),
                              );
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const RoomListPage(),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

