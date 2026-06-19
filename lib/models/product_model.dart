class ProductModel {
  final String id;
  final String name;
  final double price;
  final String image;
  final double rating;
  final String description;

  const ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    this.rating = 0.0,
    required this.description,
  });
}