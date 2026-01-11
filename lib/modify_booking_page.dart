import 'package:flutter/material.dart';

class ModifyBookingPage extends StatefulWidget {
  final String hallName;
  final String date;
  final String time;
  final List<String> currentAddons;

  const ModifyBookingPage({
    super.key,
    required this.hallName,
    required this.date,
    required this.time,
    required this.currentAddons,
  });

  @override
  State<ModifyBookingPage> createState() => _ModifyBookingPageState();
}

class _ModifyBookingPageState extends State<ModifyBookingPage> {
  late String selectedDate;
  late String timeFrom;
  late String timeTo;
  late String selectedAddon;

  @override
  void initState() {
    super.initState();
    // Setting defaults based on wireframe requirements
    selectedDate = widget.date;
    timeFrom = "2:00 PM";
    timeTo = "6:00 PM";
    selectedAddon = widget.currentAddons.isNotEmpty ? widget.currentAddons.first : "Catering";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            const SizedBox(height: 60),
            // Standardized Logo Box
            Center(
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(border: Border.all(color: Colors.black)),
                child: Image.asset(
                  'assets/images/hall_looker.png', // Fixed casing to match pubspec
                  height: 40,
                  errorBuilder: (c, e, s) => const Text("LOGO", style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
            ),
            const SizedBox(height: 15),
            const Text(
                "Modify Bookings",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, decoration: TextDecoration.underline)
            ),

            const SizedBox(height: 20),
            // Hall Identification Thumbnail
            Container(
                height: 100,
                width: 100,
                decoration: BoxDecoration(
                    border: Border.all(color: Colors.black26),
                    color: Colors.grey[100]
                ),
                child: const Icon(Icons.business, size: 50, color: Colors.grey)
            ),
            const SizedBox(height: 10),
            Text(
                widget.hallName,
                style: const TextStyle(decoration: TextDecoration.underline, fontWeight: FontWeight.bold, fontSize: 16)
            ),

            const SizedBox(height: 30),
            // Date Selection
            const Align(
                alignment: Alignment.centerLeft,
                child: Text("Date", style: TextStyle(fontWeight: FontWeight.bold))
            ),
            _customDropdown(
                ["17 December 2025", "18 December 2025", "19 December 2025"],
                selectedDate,
                    (v) => setState(() => selectedDate = v!)
            ),

            const SizedBox(height: 20),
            // Time Slot Selection Row
            const Align(
                alignment: Alignment.centerLeft,
                child: Text("Time Slot", style: TextStyle(fontWeight: FontWeight.bold))
            ),
            const SizedBox(height: 5),
            Row(
              children: [
                Expanded(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("From:", style: TextStyle(fontSize: 12)),
                    _customDropdown(["2:00 PM", "8:00 AM", "12:00 PM"], timeFrom, (v) => setState(() => timeFrom = v!)),
                  ],
                )),
                const SizedBox(width: 15),
                Expanded(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("To:", style: TextStyle(fontSize: 12)),
                    _customDropdown(["6:00 PM", "12:00 PM", "4:00 PM"], timeTo, (v) => setState(() => timeTo = v!)),
                  ],
                )),
              ],
            ),

            const SizedBox(height: 20),
            // Add-ons Dropdown
            const Align(
                alignment: Alignment.centerLeft,
                child: Text("Extra Add-ons", style: TextStyle(fontWeight: FontWeight.bold))
            ),
            _customDropdown(
                ["Catering", "Portable AC", "Sound System", "Decoration"],
                selectedAddon,
                    (v) => setState(() => selectedAddon = v!)
            ),

            const SizedBox(height: 40),
            // Action Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(
                  width: 120,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[800],
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                    ),
                    child: const Text("Back"),
                  ),
                ),
                SizedBox(
                  width: 140,
                  child: ElevatedButton(
                    onPressed: () => _showSaveDialog(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[800],
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                    ),
                    child: const Text("Save Changes"),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25),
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

  // Helper for bordered dropdowns
  Widget _customDropdown(List<String> items, String current, ValueChanged<String?> change) {
    return Container(
      margin: const EdgeInsets.only(top: 5),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(4),
        color: Colors.white,
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: current,
          isExpanded: true,
          icon: const Icon(Icons.arrow_drop_down, color: Colors.black),
          items: items.map((i) => DropdownMenuItem(value: i, child: Text(i))).toList(),
          onChanged: change,
        ),
      ),
    );
  }

  void _showSaveDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (c) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        title: const Text("Success", style: TextStyle(fontWeight: FontWeight.bold)),
        content: const Text("Your booking changes have been saved successfully."),
        actions: [
          ElevatedButton(
              onPressed: () => Navigator.popUntil(context, (r) => r.isFirst),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
              child: const Text("OK", style: TextStyle(color: Colors.white))
          ),
        ],
      ),
    );
  }
}