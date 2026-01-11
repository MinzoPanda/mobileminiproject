import 'package:flutter/material.dart';

class ManageUsersPage extends StatelessWidget {
  const ManageUsersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 60),
            // Standardized Logo Box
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
            const SizedBox(height: 15),
            const Text(
                "Manage Users",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, decoration: TextDecoration.underline)
            ),

            const SizedBox(height: 10),
            // Standardized Search Bar
            const TextField(
              decoration: InputDecoration(
                hintText: "Search User Name",
                prefixIcon: Icon(Icons.search),
                contentPadding: EdgeInsets.symmetric(horizontal: 10),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),
            // User List
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _buildUserCard(
                      context,
                      name: "Damian Desmond",
                      email: "Damian@email.com",
                      role: "User",
                      actions: ["Edit", "Suspend", "Delete"]
                  ),
                  const Divider(thickness: 1, color: Colors.black26),
                  _buildUserCard(
                      context,
                      name: "Rudy Henderson",
                      email: "Rudy@email.com",
                      role: "Admin",
                      actions: ["Edit", "Restrict"]
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),

            // Footer Navigation
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: OutlinedButton(
                  onPressed: () => Navigator.popUntil(context, (r) => r.isFirst),
                  style: OutlinedButton.styleFrom(side: const BorderSide(color: Colors.black)),
                  child: const Text("Homepage", style: TextStyle(color: Colors.black)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget for individual User Cards
  Widget _buildUserCard(BuildContext context, {
    required String name,
    required String email,
    required String role,
    required List<String> actions
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(
              child: Text(
                  "User Card",
                  style: TextStyle(fontWeight: FontWeight.bold, decoration: TextDecoration.underline)
              )
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.person, size: 20, color: Colors.grey),
              const SizedBox(width: 8),
              Text("User: $name", style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 5),
          Text("Email: $email", style: const TextStyle(color: Colors.black87)),
          Text("Role: $role", style: TextStyle(
              fontWeight: FontWeight.w600,
              color: role == "Admin" ? Colors.blue[900] : Colors.black
          )),
          const SizedBox(height: 15),
          // Dynamic Action Buttons
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: actions.map((action) => ElevatedButton(
              onPressed: () => _handleUserAction(context, action, name),
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[800],
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                  minimumSize: const Size(70, 32),
                  padding: const EdgeInsets.symmetric(horizontal: 12)
              ),
              child: Text(action, style: const TextStyle(fontSize: 12)),
            )).toList(),
          ),
        ],
      ),
    );
  }

  void _handleUserAction(BuildContext context, String action, String userName) {
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("$action performed on $userName"), duration: const Duration(seconds: 2))
    );
  }
}