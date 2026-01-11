import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ManageBookingsPage extends StatelessWidget {
  const ManageBookingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Admin: Manage Bookings")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('bookings').snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

          return ListView.builder(
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context, index) {
              var booking = snapshot.data!.docs[index];
              return Card(
                child: ListTile(
                  title: Text("${booking['hallName']} - User: ${booking['userId'].toString().substring(0, 5)}"),
                  subtitle: Text("Price: RM ${booking['totalPrice']} | Status: ${booking['status']}"),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.check, color: Colors.green),
                        onPressed: () => booking.reference.update({'status': 'Approved'}),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.red),
                        onPressed: () => booking.reference.update({'status': 'Rejected'}),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}