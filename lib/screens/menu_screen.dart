import 'package:flutter/material.dart';

class MenuScreen extends StatelessWidget {
  final Function(Map<String, String>) onAdd;

  const MenuScreen({super.key, required this.onAdd});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.orange, Colors.deepOrange],
            ),
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(25)),
          ),
          child: const Text(
            "Delicious Food 😋",
            style: TextStyle(
                fontSize: 24, color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),

        const SizedBox(height: 15),

        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(12),
            children: [
              _itemCard(context, "Burger", "Rs. 500"),
              _itemCard(context, "Pizza", "Rs. 800"),
              _itemCard(context, "Fries", "Rs. 300"),
            ],
          ),
        ),
      ],
    );
  }

  Widget _itemCard(BuildContext context, String name, String price) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 8)
        ],
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 25,
            backgroundColor: Colors.orange,
            child: Icon(Icons.fastfood, color: Colors.white),
          ),
          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold)),
                Text(price, style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),

          ElevatedButton(
            onPressed: () {
              onAdd({
                "name": name,
                "price": price,
              });

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("$name added to cart")),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
            ),
            child: const Text("Add"),
          )
        ],
      ),
    );
  }
}