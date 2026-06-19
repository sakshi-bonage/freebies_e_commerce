import 'package:flutter/material.dart';
import '../../models/product_model.dart';
import '../app_image.dart';

class ProductCard extends StatelessWidget {
  final ProductModel product;
  final VoidCallback onTap;

  const ProductCard({super.key, required this.product, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;

    return GestureDetector(
      onTap: onTap,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final imageHeight = constraints.maxHeight * 0.60;

          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(color: Colors.grey.shade200, blurRadius: 8, offset: const Offset(0, 2)),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Product Image
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                  child: AppImage(
                    path: product.image,
                    width: double.infinity,
                    height: imageHeight,
                  ),
                ),

                // Product Info
                Padding(
                  padding: EdgeInsets.all(w * 0.02),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        product.name,
                        style: TextStyle(fontWeight: FontWeight.w600, fontSize: w * 0.033),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: w * 0.008),
                      Text(
                        '\$${product.price.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: w * 0.036,
                          color: const Color(0xff1B2430),
                        ),
                      ),
                      SizedBox(height: w * 0.008),
                      Row(
                        children: [
                          Icon(Icons.star_rounded, size: w * 0.035, color: Colors.amber),
                          SizedBox(width: w * 0.005),
                          Text(
                            '${product.rating}',
                            style: TextStyle(fontSize: w * 0.03, color: Colors.grey.shade600),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
