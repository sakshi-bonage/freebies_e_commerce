import 'package:flutter/material.dart';
import '../constants/app_images.dart';
import '../models/product_model.dart';

class ProductProvider extends ChangeNotifier {
  final List<ProductModel> featuredProducts = const [
    ProductModel(id: '1', name: 'Product 1', price: 29.99, image: AppImages.pro1, rating: 4.5, description: ''),
    ProductModel(id: '2', name: 'Product 2', price: 49.99, image: AppImages.pro2, rating: 4.0, description: ''),
    ProductModel(id: '3', name: 'Product 3', price: 19.99, image: AppImages.pro3, rating: 3.8, description: ''),
    ProductModel(id: '4', name: 'Product 4', price: 99.99, image: AppImages.pro1, rating: 4.9, description: ''),
  ];
}
