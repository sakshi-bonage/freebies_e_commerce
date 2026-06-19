import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/cart_provider.dart';
import 'search_screen.dart';
import 'category_screen.dart';
import 'cart_screen.dart';
import 'wishlist_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  final String userName;

  const HomeScreen({super.key, required this.userName});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  List<Map<String, dynamic>> wishlistItems = [];

  final List<Map<String, dynamic>> products = [
    {"name": "iPhone 15", "price": "₹79,999", "image": "assets/image/iphone15.jpg", "wishlist": false},
    {"name": "Headphones", "price": "₹1,999", "image": "assets/image/headphone.jpg", "wishlist": false},
    {"name": "Beauty Kit", "price": "₹999", "image": "assets/image/beauty.jpg", "wishlist": false},
    {"name": "Books", "price": "₹599", "image": "assets/image/books.jpg", "wishlist": false},
    {"name": "Fashion Wear", "price": "₹799", "image": "assets/image/fashion.jpg", "wishlist": false},
    {"name": "Groceries", "price": "₹299", "image": "assets/image/groceray.jpg", "wishlist": false},
    {"name": "Sports Kit", "price": "₹1499", "image": "assets/image/sport.jpg", "wishlist": false},
    {"name": "Toy Car", "price": "₹499", "image": "assets/image/toy.jpg", "wishlist": false},
  ];

  final List<Map<String, String>> categories = [
    {"name": "Beauty", "image": "assets/image/beauty.jpg"},
    {"name": "Books", "image": "assets/image/books.jpg"},
    {"name": "Electronics", "image": "assets/image/electronic.jpg"},
    {"name": "Fashion", "image": "assets/image/fashion.jpg"},
    {"name": "Groceries", "image": "assets/image/groceray.jpg"},
    {"name": "Sports", "image": "assets/image/sport.jpg"},
    {"name": "Toys", "image": "assets/image/toy.jpg"},
  ];

  void toggleWishlist(int index) {
    setState(() {
      bool isFav = products[index]["wishlist"] ?? false;
      products[index]["wishlist"] = !isFav;

      if (!isFav) {
        wishlistItems.add(products[index]);
      } else {
        wishlistItems.removeWhere(
          (item) => item["name"] == products[index]["name"],
        );
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          products[index]["wishlist"]
              ? "Added to wishlist"
              : "Removed from wishlist",
        ),
      ),
    );
  }

  void addToCart(Map<String, dynamic> product) {
    Provider.of<CartProvider>(context, listen: false).addToCart(product);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Success"),
        content: Text("${product["name"]} added to cart"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Text("Mega Mart"),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => WishlistScreen(
                    wishlistItems: wishlistItems,
                    count: wishlistItems.length,
                  ),
                ),
              );
            },
          ),
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CartScreen(count: 0)),
                  );
                },
              ),
              if (cart.cartCount > 0)
                Positioned(
                  right: 5,
                  top: 5,
                  child: CircleAvatar(
                    radius: 8,
                    backgroundColor: Colors.red,
                    child: Text(
                      "${cart.cartCount}",
                      style: const TextStyle(fontSize: 10, color: Colors.white),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 15),

            Padding(
              padding: const EdgeInsets.all(15),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SearchScreen(count: 0)),
                  );
                },
                child: AbsorbPointer(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Search Products",
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            Container(
              margin: const EdgeInsets.symmetric(horizontal: 15),
              height: 180,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                image: const DecorationImage(
                  image: AssetImage("assets/image/banner1.jpg"),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 15),
                child: Text(
                  "Categories",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: categories.length,
              padding: const EdgeInsets.all(15),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                childAspectRatio: 0.8,
              ),
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundImage: AssetImage(categories[index]["image"]!),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      categories[index]["name"]!,
                      style: const TextStyle(fontSize: 11),
                    ),
                  ],
                );
              },
            ),

            const Padding(
              padding: EdgeInsets.all(15),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Featured Products",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: products.length,
              padding: const EdgeInsets.all(15),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.62,
              ),
              itemBuilder: (context, index) {
                final product = products[index];

                return Card(
                  child: Column(
                    children: [
                      Expanded(
                        child: Image.asset(product["image"], fit: BoxFit.cover),
                      ),
                      Text(product["name"]),
                      Text(
                        product["price"],
                        style: const TextStyle(color: Colors.green),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            icon: Icon(
                              product["wishlist"]
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: Colors.red,
                            ),
                            onPressed: () => toggleWishlist(index),
                          ),
                          ElevatedButton(
                            onPressed: () => addToCart(product),
                            child: const Text("Cart"),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: Colors.green,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });

          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CategoryScreen()),
            );
          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CartScreen(count: 0)),
            );
          } else if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ProfileScreen(
                  userName: widget.userName,
                  cartCount: cart.cartCount,
                  wishlistCount: wishlistItems.length,
                ),
              ),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.category), label: "Category"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}