import 'package:flutter/material.dart';

class CartProvider extends ChangeNotifier {
  final List<Map<String, dynamic>> _cartItems = [];
final List<Map<String, dynamic>> _items = [];

List<Map<String, dynamic>> get items => _items;
  List<Map<String, dynamic>> get cartItems => _cartItems;

  int get cartCount => _cartItems.length;

  double get totalPrice {
    double total = 0;
    for (var item in _cartItems) {
      String price =
          item["price"].replaceAll("₹", "").replaceAll(",", "");
      total += double.parse(price);
    }
    return total;
  }

  void addToCart(Map<String, dynamic> product) {
    _cartItems.add(product);
    notifyListeners();
  }

  void removeFromCart(int index) {
    _cartItems.removeAt(index);
    notifyListeners();
  }
}