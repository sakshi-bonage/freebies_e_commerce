import 'package:flutter/material.dart';

class SearchScreen extends StatefulWidget {
  final int count;
  const SearchScreen({super.key, required this.count});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final List<Map<String, String>> allProducts = [
    {
      "name": "iPhone 15",
      "price": "₹79,999",
      "image": "assets/image/iphone15.jpg",
    },
    {
      "name": "Headphones",
      "price": "₹1,999",
      "image": "assets/image/headphone.jpg",
    },
    {
      "name": "Beauty Kit",
      "price": "₹999",
      "image": "assets/image/beauty.jpg",
    },
    {
      "name": "Books",
      "price": "₹599",
      "image": "assets/image/books.jpg",
    },
    {
      "name": "Fashion Wear",
      "price": "₹799",
      "image": "assets/image/fashion.jpg",
    },
    {
      "name": "Groceries",
      "price": "₹299",
      "image": "assets/image/groceray.jpg",
    },
  ];

  List<Map<String, String>> filteredProducts = [];

  @override
  void initState() {
    super.initState();
    filteredProducts = allProducts;
  }

  void searchProduct(String value) {
    setState(() {
      filteredProducts = allProducts
          .where((product) =>
              product["name"]!.toLowerCase().contains(value.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Search Products"),
        backgroundColor: Colors.green,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: searchProduct,
              decoration: InputDecoration(
                hintText: "Search product...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredProducts.length,
              itemBuilder: (context, index) {
                final product = filteredProducts[index];

                return ListTile(
                  leading: Image.asset(
                    product["image"]!,
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  ),
                  title: Text(product["name"]!),
                  subtitle: Text(product["price"]!),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}