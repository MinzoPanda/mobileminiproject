import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class BookingProvider with ChangeNotifier {
  String? _selectedHallName;
  double _basePrice = 0.0;
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime; // Added Time variable
  bool _isBooking = false;
  List<String> _selectedAddons = [];
  double _addonsTotal = 0.0;
  bool _isAdmin = false;

  // Getters
  String get selectedHallName => _selectedHallName ?? "No Hall Selected";
  bool get isAdmin => _isAdmin;
  double get totalPrice => _basePrice + _addonsTotal;
  bool get isBooking => _isBooking;

  // Format Time for Display/Firebase
  String get formattedTime => _selectedTime != null
      ? "${_selectedTime!.hour}:${_selectedTime!.minute.toString().padLeft(2, '0')}"
      : "Not Selected";

  void checkAdminStatus(String email) {
    if (email.trim().toLowerCase() == 'minzo407@yahoo.com') {
      _isAdmin = true;
    } else {
      _isAdmin = false;
    }
    notifyListeners();
  }

  void setHall(String name, double price) {
    _selectedHallName = name;
    _basePrice = price;
    _selectedAddons = [];
    _addonsTotal = 0.0;
    notifyListeners();
  }

  void updateAddons(List<String> addons, double total) {
    _selectedAddons = addons;
    _addonsTotal = total;
    notifyListeners();
  }

  void setDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }

  void setTime(TimeOfDay time) {
    _selectedTime = time;
    notifyListeners();
  }

  Future<bool> confirmBooking() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null || _selectedHallName == null || _selectedDate == null || _selectedTime == null) return false;

    _isBooking = true;
    notifyListeners();

    try {
      await FirebaseFirestore.instance.collection('bookings').add({
        'userId': user.uid,
        'userEmail': user.email,
        'hallName': _selectedHallName,
        'addons': _selectedAddons,
        'date': _selectedDate!.toIso8601String().split('T')[0],
        'time': formattedTime, // Save the time string
        'totalPrice': totalPrice,
        'timestamp': FieldValue.serverTimestamp(),
      });
      _isBooking = false;
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint("Firebase Error: $e");
      _isBooking = false;
      notifyListeners();
      return false;
    }
  }
}