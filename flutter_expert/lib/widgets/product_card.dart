// ProductCard widget
import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final String name;
  final double price;
  final String imageUrl;

  const ProductCard({
    super.key,
    required this.name,
    required this.price,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          Image.network(imageUrl, height: 100, fit: BoxFit.cover),
          Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
          Text('3${price.toStringAsFixed(2)}'),
        ],
      ),
    );
  }
}
