import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

class AlertPage extends StatefulWidget {
  const AlertPage({super.key});

  @override
  State<AlertPage> createState() => _AlertPageState();
}

class _AlertPageState extends State<AlertPage> {
  final db = FirebaseDatabase.instance.ref();

  String alertText = "All Systems Normal";
  Color alertColor = Colors.green;
  IconData alertIcon = Icons.check_circle;

  @override
  void initState() {
    super.initState();

    db.child("sensor").onValue.listen((event) {
      final data = event.snapshot.value as Map?;

      if (data != null) {
        int gas = data["gas"] ?? 0;

        setState(() {
          if (gas > 3000) {
            alertText = "GAS LEAK DETECTED!";
            alertColor = Colors.red;
            alertIcon = Icons.warning_amber_rounded;
          } else if (gas > 1500) {
            alertText = "Warning: Gas Level Increasing";
            alertColor = Colors.orange;
            alertIcon = Icons.info_outline;
          } else {
            alertText = "All Systems Normal";
            alertColor = Colors.green;
            alertIcon = Icons.check_circle;
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      padding: const EdgeInsets.all(20),
      color: Colors.grey[100],
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Card(
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  // ICON
                  Icon(
                    alertIcon,
                    size: 80,
                    color: alertColor,
                  ),

                  const SizedBox(height: 15),

                  // TITLE
                  const Text(
                    "System Alert Status",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  // ALERT TEXT BOX
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: alertColor.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: alertColor),
                    ),
                    child: Text(
                      alertText,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: alertColor,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // STATUS LEGEND
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text("Status Guide:",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      SizedBox(height: 8),
                      Text("🟢 Normal - Safe system condition"),
                      Text("🟠 Warning - Gas level increasing"),
                      Text("🔴 Danger - Gas leak detected"),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}