import 'package:flutter/material.dart';

class CancellationDialogPage extends StatelessWidget {
  final String hallName;
  final String date;
  final String time;
  final List<String> addons;

  const CancellationDialogPage({
    super.key,
    required this.hallName,
    required this.date,
    required this.time,
    required this.addons,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          children: [
            const SizedBox(height: 60),
            // Updated Logo Container
            Center(
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(border: Border.all(color: Colors.black)),
                child: Image.asset(
                  'assets/images/hall_looker.png',
                  height: 40,
                  errorBuilder: (c, e, s) => const Text("LOGO", style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
            ),
            const SizedBox(height: 30),
            // Preview of the booking being cancelled
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                    height: 100,
                    width: 100,
                    decoration: BoxDecoration(border: Border.all(color: Colors.black), color: Colors.grey[200]),
                    child: const Icon(Icons.image, size: 50)
                ),
                const SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(hallName, style: const TextStyle(fontWeight: FontWeight.bold, decoration: TextDecoration.underline)),
                    Text("Date: $date"),
                    Text("Time: $time"),
                    Text("Extra Addons:\ni) ${addons.join(', ')}"),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 50),
            // Enhanced Warning Text with Underlines for exact UI match
            RichText(
              textAlign: TextAlign.center,
              text: const TextSpan(
                style: TextStyle(color: Colors.black, fontSize: 18, height: 1.5),
                children: [
                  TextSpan(text: "Cancelling will "),
                  TextSpan(
                      text: "remove",
                      style: TextStyle(fontWeight: FontWeight.bold, decoration: TextDecoration.underline)
                  ),
                  TextSpan(text: " this\nbooking from your schedule and\ncannot be "),
                  TextSpan(
                      text: "undone",
                      style: TextStyle(fontWeight: FontWeight.bold, decoration: TextDecoration.underline)
                  ),
                  TextSpan(text: "."),
                ],
              ),
            ),

            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => _showDone(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[800],
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
              ),
              child: const Text("Cancel Booking"),
            ),
            const Spacer(),
            // Navigation Buttons
            SizedBox(
              width: 150,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[800],
                    foregroundColor: Colors.white
                ),
                child: const Text("Back"),
              ),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: () => Navigator.popUntil(context, (r) => r.isFirst),
              style: OutlinedButton.styleFrom(side: const BorderSide(color: Colors.black)),
              child: const Text("Homepage", style: TextStyle(color: Colors.black)),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void _showDone(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (c) => AlertDialog(
        title: const Text("Cancelled"),
        content: const Text("The booking has been successfully removed."),
        actions: [
          TextButton(
              onPressed: () => Navigator.popUntil(context, (r) => r.isFirst),
              child: const Text("OK", style: TextStyle(color: Colors.black))
          )
        ],
      ),
    );
  }
}