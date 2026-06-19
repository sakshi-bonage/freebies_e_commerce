import 'package:flutter/material.dart';
import '../constants/app_images.dart';
import '../models/banner_model.dart';
import '../models/category_model.dart';

class HomeProvider extends ChangeNotifier {
  final List<BannerModel> banners = const [
    BannerModel(id: '1', imageUrl: AppImages.banner1, title: 'Summer Sale'),
    BannerModel(id: '2', imageUrl: AppImages.banner2, title: 'New Arrivals'),
  ];

  final List<CategoryModel> categories = const [
    CategoryModel(id: '1', name: 'Electronics', icon: AppImages.pro1),
    CategoryModel(id: '2', name: 'Fashion', icon: AppImages.pro2),
    CategoryModel(id: '3', name: 'Home', icon: AppImages.pro3),
  ];
}
