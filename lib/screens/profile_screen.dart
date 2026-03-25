import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 30),

          // 👤 Profile Image
          const CircleAvatar(
            radius: 50,
            backgroundColor: Colors.orange,
            child: Icon(Icons.person, size: 50, color: Colors.white),
          ),

          const SizedBox(height: 10),

          // 👤 Name
          const Text(
            "Laiba 👋",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 5),

          // 📧 Email
          const Text(
            "laiba@gmail.com",
            style: TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 25),

          // 🔥 Options Card
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              children: [

                _tile(Icons.shopping_bag, "My Orders"),
                _tile(Icons.favorite, "Favorites"),
                _tile(Icons.settings, "Settings"),
                _tile(Icons.help, "Help & Support"),

              ],
            ),
          ),

          const SizedBox(height: 30),

          // 🔴 Logout Button
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
            ),
            child: const Text("Logout"),
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }

  // 🔹 Reusable Tile
  Widget _tile(IconData icon, String text) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.orange),
        title: Text(text),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {},
      ),
    );
  }
}