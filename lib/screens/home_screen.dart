import 'package:flutter/material.dart';
import 'menu_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';
import '../widgets/drawer_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  List<Map<String, String>> cartItems = [];

  @override
  Widget build(BuildContext context) {
    final screens = [
      MenuScreen(
        onAdd: (item) {
          setState(() {
            cartItems.add(item);
          });
        },
      ),
      CartScreen(
        cartItems: cartItems,
        onRemove: (index) {
          setState(() {
            cartItems.removeAt(index);
          });
        },
      ),
      const ProfileScreen(),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Food App 🍔")),

      // 🔥 UPDATED DRAWER
      drawer: DrawerWidget(
        onHomeTap: () {
          setState(() {
            _currentIndex = 0; // Home/Menu
          });
          Navigator.pop(context);
        },
      ),

      body: screens[_currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.orange,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.restaurant), label: "Menu"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}