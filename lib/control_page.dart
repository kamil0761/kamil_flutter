import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

class ControlPage extends StatefulWidget {
  const ControlPage({super.key});

  @override
  State<ControlPage> createState() => _ControlPageState();
}

class _ControlPageState extends State<ControlPage> {
  final db = FirebaseDatabase.instance.ref();

  int motor = 0;

  @override
  void initState() {
    super.initState();

    db.child("control/motor").onValue.listen((event) {
      setState(() {
        motor = (event.snapshot.value ?? 0) as int;
      });
    });
  }

  void toggleMotor() {
    db.child("control/motor").set(motor == 1 ? 0 : 1);
  }

  @override
  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: toggleMotor,
        child: Container(
          width: 220,
          height: 220,
          decoration: BoxDecoration(
            color: motor == 1 ? Colors.red : Colors.green,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 15,
                spreadRadius: 3,
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              const Icon(
                Icons.power_settings_new,
                size: 70,
                color: Colors.white,
              ),

              const SizedBox(height: 10),

              Text(
                motor == 1 ? "ON" : "OFF",
                style: const TextStyle(
                  fontSize: 28,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }}