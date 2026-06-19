import 'package:flutter/material.dart';

class WishlistScreen extends StatelessWidget {
  final int count;
  final List<Map<String, dynamic>> wishlistItems;

  const WishlistScreen({
    super.key,
    required this.wishlistItems, required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Wishlist"),
        backgroundColor: Colors.green,
      ),
      body: wishlistItems.isEmpty
          ? const Center(
              child: Text("No products in wishlist"),
            )
          : ListView.builder(
              itemCount: wishlistItems.length,
              itemBuilder: (context, index) {
                final item = wishlistItems[index];

                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    leading: Image.asset(
                      item["image"],
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                    ),
                    title: Text(item["name"]),
                    subtitle: Text(item["price"]),
                    trailing: const Icon(
                      Icons.favorite,
                      color: Colors.red,
                    ),
                  ),
                );
              },
            ),
    );
  }
}