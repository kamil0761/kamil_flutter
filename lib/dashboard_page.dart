import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final db = FirebaseDatabase.instance.ref();

  int soil = 0;
  int gas = 0;
  int water = 0;

  bool isDarkMode = false;

  @override
  void initState() {
    super.initState();

    db.child("sensor").onValue.listen((event) {
      final data = event.snapshot.value as Map?;

      if (data != null) {
        setState(() {
          soil = data["soil"] ?? 0;
          gas = data["gas"] ?? 0;
          water = data["distance"] ?? 0;
        });
      }
    });
  }

  // ================= CARD =================
  Widget card(String title, int value, Color color, String imagePath) {
    return Card(
      color: isDarkMode ? Colors.grey[900] : Colors.white,
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            Image.asset(
              imagePath,
              height: 70,
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: isDarkMode ? Colors.white : Colors.black,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              value.toString(),
              style: TextStyle(
                color: color,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Container(
      color: isDarkMode ? Colors.black : Colors.white,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                // ================= TOP BAR =================
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Mode",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: isDarkMode ? Colors.white : Colors.black,
                      ),
                    ),
                    Switch(
                      value: isDarkMode,
                      onChanged: (value) {
                        setState(() {
                          isDarkMode = value;
                        });
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                // ================= DESCRIPTION BOX =================
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: isDarkMode ? Colors.grey[850] : Colors.blue[50],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isDarkMode
                          ? Colors.grey
                          : Colors.blue.shade200,
                    ),
                  ),
                  child: Column(
                    children: [

                      Text(
                        "Smart Room Monitoring System",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: isDarkMode
                              ? Colors.white
                              : Colors.blue[900],
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        "This IoT-based system monitors environmental conditions in real time using ESP32 and multiple sensors such as soil moisture, gas, and water level sensors. "
                            "The data is sent to Firebase Realtime Database and displayed on a Flutter mobile application. "
                            "It allows users to monitor conditions remotely, improving safety, automation, and efficiency.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.4,
                          color: isDarkMode
                              ? Colors.grey[300]
                              : Colors.grey[800],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // ================= CARDS =================
                card(
                  "Soil Moisture",
                  soil,
                  Colors.brown,
                  "assets/soil.png",
                ),

                const SizedBox(height: 10),

                card(
                  "Gas Level",
                  gas,
                  Colors.red,
                  "assets/gas.png",
                ),

                const SizedBox(height: 10),

                card(
                  "Water Level",
                  water,
                  Colors.blue,
                  "assets/water.png",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}