import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SummaryConfirmationPage extends StatelessWidget {
  final String hallName;
  final String date;
  final String time;
  final List<String> addons;
  final int finalPrice;

  const SummaryConfirmationPage({
    super.key,
    required this.hallName,
    required this.date,
    required this.time,
    required this.addons,
    required this.finalPrice,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Final Summary")),
      body: Center(
        child: Column(
          children: [
            Text("Hall: $hallName", style: const TextStyle(fontSize: 20)),
            Text("Date: $date"),
            Text("Total: RM $finalPrice"),
            const Spacer(),
            ElevatedButton(
              onPressed: () async {
                final user = FirebaseAuth.instance.currentUser;
                await FirebaseFirestore.instance.collection('bookings').add({
                  'userId': user?.uid ?? "guest",
                  'hallName': hallName,
                  'date': date,
                  'time': time,
                  'totalPrice': finalPrice,
                  'addons': addons,
                });
                Navigator.popUntil(context, ModalRoute.withName('/hall_selection'));
              },
              child: const Text("Confirm Booking"),
            )
          ],
        ),
      ),
    );
  }
}