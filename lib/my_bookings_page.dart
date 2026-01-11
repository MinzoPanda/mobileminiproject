import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class MyBookingsPage extends StatelessWidget {
  const MyBookingsPage({super.key});

  // Function to handle cancellation
  Future<void> _cancelBooking(BuildContext context, String docId) async {
    bool? confirm = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Cancel Booking?"),
        content: const Text("Are you sure you want to cancel this hall reservation?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("No, Keep it"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text("Yes, Cancel", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      try {
        await FirebaseFirestore.instance.collection('bookings').doc(docId).delete(); // Delete from Firestore
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Booking cancelled successfully")),
          );
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Error cancelling booking")),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Bookings"),
        backgroundColor: Colors.blueAccent,
      ),
      body: user == null
          ? const Center(child: Text("Please login to see bookings"))
          : StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('bookings')
            .where('userId', isEqualTo: user.uid) // Filter for current user
            .orderBy('timestamp', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("You have no active bookings."));
          }

          return ListView(
            padding: const EdgeInsets.symmetric(vertical: 10),
            children: snapshot.data!.docs.map((doc) {
              Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

              String hallName = data['hallName'] ?? "Unknown Hall";
              String date = data['date'] ?? "No Date";
              String time = data['time'] ?? "No Time";
              double price = (data['totalPrice'] ?? 0).toDouble();

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                elevation: 3,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                child: ListTile(
                  leading: const Icon(Icons.event_available, color: Colors.blueAccent, size: 40),
                  title: Text(hallName, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(
                    "Date: $date\nTime: $time\nTotal: RM ${price.toStringAsFixed(2)}",
                    style: const TextStyle(height: 1.4),
                  ),
                  isThreeLine: true,
                  // ADDED: Cancel Button for User
                  trailing: IconButton(
                    icon: const Icon(Icons.cancel_outlined, color: Colors.red),
                    tooltip: 'Cancel Booking',
                    onPressed: () => _cancelBooking(context, doc.id),
                  ),
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}