import 'package:flutter/material.dart';

class DrawerWidget extends StatelessWidget {
  final VoidCallback onHomeTap;

  const DrawerWidget({super.key, required this.onHomeTap});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const UserAccountsDrawerHeader(
            decoration: BoxDecoration(color: Colors.orange),
            accountName: Text("Laiba"),
            accountEmail: Text("laiba@gmail.com"),
          ),

          ListTile(
            leading: const Icon(Icons.home),
            title: const Text("Home"),
            onTap: onHomeTap, // ✅ FIXED
          ),

          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text("Logout"),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}