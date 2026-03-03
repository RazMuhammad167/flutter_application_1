import 'package:flutter/material.dart';

import 'model_class.dart';

class ProductProvider with ChangeNotifier {
  final List<Product> _items = [
    Product(id: '1', title: 'Shoes', price: 59.99),
    Product(id: '2', title: 'Watch', price: 120.00),
    Product(id: '3', title: 'Bag', price: 75.50),
  ];

  List<Product> get items => _items;

  void toggleFavorite(String id) {
    final product = _items.firstWhere((p) => p.id == id);
    product.isFavorite = !product.isFavorite;
    notifyListeners();
  }
}
