import 'package:flutter/material.dart';
import '../models/product_model.dart';
import 'product_card.dart';

class ProductGrid extends StatelessWidget {
  final List<Product> products = [
    Product(
      id: '1',
      name: 'Cotton T-Shirt',
      brand: 'Roadster',
      price: 499,
      originalPrice: 999,
      discount: 50,
      imageUrl:
          'https://via.placeholder.com/300x400/FF3F6C/FFFFFF?text=T-Shirt',
      rating: 4.5,
    ),
    Product(
      id: '2',
      name: 'Printed Dress',
      brand: 'H&M',
      price: 1299,
      originalPrice: 2599,
      discount: 50,
      imageUrl: 'https://via.placeholder.com/300x400/282C3F/FFFFFF?text=Dress',
      rating: 4.6,
    ),
    Product(
      id: '3',
      name: 'Running Shoes',
      brand: 'Nike',
      price: 2999,
      originalPrice: 4999,
      discount: 40,
      imageUrl: 'https://via.placeholder.com/300x400/1DB584/FFFFFF?text=Shoes',
      rating: 4.8,
    ),
    Product(
      id: '4',
      name: 'Slim Jeans',
      brand: 'Levis',
      price: 1599,
      originalPrice: 3199,
      discount: 50,
      imageUrl: 'https://via.placeholder.com/300x400/FF905A/FFFFFF?text=Jeans',
      rating: 4.7,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Deals of the Day',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF282C3F),
            ),
          ),
          SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.7,
            ),
            itemCount: products.length,
            itemBuilder: (context, index) {
              return ProductCard(product: products[index]);
            },
          ),
        ],
      ),
    );
  }
}
