import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart' hide EmailAuthProvider;
import 'package:firebase_ui_auth/firebase_ui_auth.dart';
import 'package:provider/provider.dart';

import 'booking_provider.dart';
import 'hall_selection_page.dart';
import 'admin_dashboard_page.dart';
import 'service_customization_page.dart';
import 'date_time_picker_page.dart';
import 'my_bookings_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  FirebaseUIAuth.configureProviders([EmailAuthProvider()]);

  runApp(
    ChangeNotifierProvider(
      create: (context) => BookingProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/login',
      routes: {
        '/hall_selection': (context) => const HallSelectionPage(),
        '/admin_dashboard': (context) => const AdminDashboardPage(),
        '/service_customization': (context) => const ServiceCustomizationPage(),
        '/date_time_picker': (context) => const DateTimePickerPage(),
        '/my_bookings': (context) => const MyBookingsPage(),
        '/login': (context) => SignInScreen(
          providers: [EmailAuthProvider()],
          actions: [
            AuthStateChangeAction<SignedIn>((context, state) async {
              final user = state.user;
              if (user?.email != null) {
                final provider = Provider.of<BookingProvider>(context, listen: false);
                provider.checkAdminStatus(user!.email!);

                // Wait for the provider to update the isAdmin boolean
                await Future.delayed(const Duration(milliseconds: 500));

                if (provider.isAdmin) {
                  Navigator.pushReplacementNamed(context, '/admin_dashboard');
                } else {
                  Navigator.pushReplacementNamed(context, '/hall_selection');
                }
              }
            }),
          ],
        ),
      },
    );
  }
}