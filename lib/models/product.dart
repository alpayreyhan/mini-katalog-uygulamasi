import 'package:flutter/material.dart';

class Product {
  final int id;
  final String name;
  final String category;
  final double price;
  final double rating;
  final int stock;
  final String image;
  final String icon;
  final String colorHex;
  final String description;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.rating,
    required this.stock,
    required this.image,
    required this.icon,
    required this.colorHex,
    required this.description,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      name: json['name'] as String,
      category: json['category'] as String,
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      stock: json['stock'] as int,
      image: json['image'] as String,
      icon: json['icon'] as String? ?? 'shopping_bag',
      colorHex: json['colorHex'] as String? ?? '1E3A8A',
      description: json['description'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'price': price,
      'rating': rating,
      'stock': stock,
      'image': image,
      'icon': icon,
      'colorHex': colorHex,
      'description': description,
    };
  }

  Color get accentColor {
    return Color(int.parse('FF$colorHex', radix: 16));
  }

  IconData get iconData {
    switch (icon) {
      case 'headphones':
        return Icons.headphones;
      case 'keyboard':
        return Icons.keyboard;
      case 'watch':
        return Icons.watch;
      case 'checkroom':
        return Icons.checkroom;
      case 'directions_run':
        return Icons.directions_run;
      case 'menu_book':
        return Icons.menu_book;
      case 'coffee':
        return Icons.coffee;
      case 'lightbulb':
        return Icons.lightbulb_outline;
      default:
        return Icons.shopping_bag_outlined;
    }
  }
}

class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  double get subtotal => product.price * quantity;
}
