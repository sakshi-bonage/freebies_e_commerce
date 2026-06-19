import 'package:flutter/material.dart';

class CategoryProvider extends ChangeNotifier {
  final List<Map<String, String>> categories = [
    {"name": "Beauty", "image": "assets/image/beauty.jpg"},
    {"name": "Books", "image": "assets/image/books.jpg"},
    {"name": "Electronics", "image": "assets/image/electronic.jpg"},
    {"name": "Fashion", "image": "assets/image/fashion.jpg"},
    {"name": "Groceries", "image": "assets/image/groceray.jpg"},
    {"name": "Sports", "image": "assets/image/sport.jpg"},
    {"name": "Toys", "image": "assets/image/toy.jpg"},
  ];

  int selectedIndex = -1;

  void selectCategory(int index) {
    selectedIndex = index;
    notifyListeners();
  }
}