class Product {
  final String id;
  final String name;
  final String brand;
  final double price;
  final double originalPrice;
  final int discount;
  final String imageUrl;
  final double rating;
  final List<String> colors;
  final List<String> sizes;

  Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.price,
    required this.originalPrice,
    required this.discount,
    required this.imageUrl,
    required this.rating,
    this.colors = const [],
    this.sizes = const [],
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      brand: json['brand'],
      price: json['price'].toDouble(),
      originalPrice: json['originalPrice'].toDouble(),
      discount: json['discount'],
      imageUrl: json['imageUrl'],
      rating: json['rating'].toDouble(),
      colors: List<String>.from(json['colors'] ?? []),
      sizes: List<String>.from(json['sizes'] ?? []),
    );
  }
}
