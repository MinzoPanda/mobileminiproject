import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart'; // Add this import

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blueAccent, Colors.blue],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/hall_looker.png',
              height: 180,
              width: 180,
              errorBuilder: (context, error, stackTrace) =>
              const Icon(Icons.business, size: 100, color: Colors.white),
            ),
            const SizedBox(height: 20),
            const Text(
              "Hall Looker",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 60),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.blue,
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              onPressed: () {
                // Check if user is logged in
                final user = FirebaseAuth.instance.currentUser;

                if (user != null) {
                  // If logged in, go to hall selection
                  Navigator.pushNamed(context, '/hall_selection');
                } else {
                  // If NOT logged in, go to login screen
                  Navigator.pushNamed(context, '/login');
                }
              },
              child: const Text("Start Booking", style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}