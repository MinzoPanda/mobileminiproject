import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'booking_provider.dart';

class HallDetailsPage extends StatelessWidget {
  // FIXED: Removed the manual hallName and basePrice variables from here
  const HallDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Listen to the BookingProvider to get the data
    final booking = Provider.of<BookingProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(booking.selectedHallName), // Pulls name from Provider
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Hall Description",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              "You have selected ${booking.selectedHallName}. This hall is perfect for weddings, corporate events, and parties.",
              style: const TextStyle(fontSize: 16),
            ),
            const Divider(height: 40),
            Text(
              "Base Price: RM ${booking.totalPrice}", // Pulls price from Provider
              style: const TextStyle(fontSize: 20, color: Colors.blue, fontWeight: FontWeight.bold),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  // Navigate to customization next
                  Navigator.pushNamed(context, '/service_customization');
                },
                child: const Text("Continue to Services"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}