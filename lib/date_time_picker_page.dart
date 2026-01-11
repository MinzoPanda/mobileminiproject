import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // Add this for easy date formatting
import 'package:provider/provider.dart';
import 'booking_provider.dart';

class DateTimePickerPage extends StatefulWidget {
  const DateTimePickerPage({super.key});

  @override
  State<DateTimePickerPage> createState() => _DateTimePickerPageState();
}

class _DateTimePickerPageState extends State<DateTimePickerPage> {
  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  @override
  Widget build(BuildContext context) {
    final booking = Provider.of<BookingProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Schedule Your Event"), backgroundColor: Colors.blueAccent),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text("Finalize Your Booking", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),

            // Date Picker Card - FIXED: Explicit date check and formatting
            Card(
              child: ListTile(
                leading: const Icon(Icons.calendar_month, color: Colors.blue),
                title: const Text("Date:"),
                subtitle: Text(
                  selectedDate == null
                      ? "Not Selected"
                      : DateFormat('yyyy-MM-dd').format(selectedDate!),
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                onTap: () async {
                  DateTime? picked = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2027),
                  );
                  if (picked != null) {
                    setState(() => selectedDate = picked);
                    booking.setDate(picked); // Update provider immediately
                  }
                },
              ),
            ),

            // Time Picker Card
            Card(
              child: ListTile(
                leading: const Icon(Icons.timer, color: Colors.blue),
                title: const Text("Time:"),
                subtitle: Text(
                  selectedTime == null
                      ? "Not Selected"
                      : selectedTime!.format(context),
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                onTap: () async {
                  TimeOfDay? picked = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                  );
                  if (picked != null) {
                    setState(() => selectedTime = picked);
                    booking.setTime(picked); // Update provider immediately
                  }
                },
              ),
            ),

            const Spacer(),

            // Confirm Button - Enabled only when both are selected
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: (selectedDate == null || selectedTime == null) ? Colors.grey : Colors.green,
                ),
                onPressed: (selectedDate == null || selectedTime == null || booking.isBooking)
                    ? null
                    : () async {
                  bool success = await booking.confirmBooking();
                  if (context.mounted) {
                    if (success) {
                      ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Booking Successful!"))
                      );
                      Navigator.pushNamedAndRemoveUntil(context, '/hall_selection', (route) => false);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Booking Failed."))
                      );
                    }
                  }
                },
                child: booking.isBooking
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Confirm Booking", style: TextStyle(fontSize: 18, color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}