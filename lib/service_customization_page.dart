import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'booking_provider.dart';
import 'date_time_picker_page.dart';

class ServiceCustomizationPage extends StatefulWidget {
  const ServiceCustomizationPage({super.key});

  @override
  State<ServiceCustomizationPage> createState() => _ServiceCustomizationPageState();
}

class _ServiceCustomizationPageState extends State<ServiceCustomizationPage> {
  final Map<String, double> _availableServices = {
    'Catering Service': 1500.0,
    'PA System & Lighting': 500.0,
    'Decoration Package': 800.0,
    'Photography': 1200.0,
  };

  final List<String> _selectedList = [];

  void _toggleService(String service) {
    setState(() {
      if (_selectedList.contains(service)) {
        _selectedList.remove(service);
      } else {
        _selectedList.add(service);
      }
    });

    double total = 0.0;
    for (var s in _selectedList) {
      total += _availableServices[s] ?? 0.0;
    }

    // This now matches the method we added to BookingProvider
    Provider.of<BookingProvider>(context, listen: false).updateAddons(_selectedList, total);
  }

  @override
  Widget build(BuildContext context) {
    final booking = Provider.of<BookingProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Customize Services"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              "Services for: ${booking.selectedHallName}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: ListView(
              children: _availableServices.keys.map((service) {
                return CheckboxListTile(
                  title: Text(service),
                  subtitle: Text("RM ${_availableServices[service]}"),
                  value: _selectedList.contains(service),
                  onChanged: (bool? value) => _toggleService(service),
                );
              }).toList(),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)]),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Total Price:", style: TextStyle(fontSize: 18)),
                    Text("RM ${booking.totalPrice.toStringAsFixed(2)}", style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blue)),
                  ],
                ),
                const SizedBox(height: 15),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const DateTimePickerPage())),
                    child: const Text("Next: Choose Date"),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}