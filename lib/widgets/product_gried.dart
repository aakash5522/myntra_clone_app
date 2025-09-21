import 'package:flutter/material.dart';
import 'product_card.dart';
import 'package:myntra_clone/models/product_model.dart';

class ProductGrid extends StatelessWidget {
  final List<ProductModel> products;

  const ProductGrid({Key? key, required this.products}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: screenWidth * 0.03,
      mainAxisSpacing: screenWidth * 0.03,
      childAspectRatio: 0.7,
      children: products
          .map((product) => ProductCard(
                brand: product.brand,
                name: product.name,
                price: product.price,
                originalPrice: product.originalPrice,
                discount: product.discount,
                imagePath: product.imagePath,
              ))
          .toList(),
    );
  }
}
