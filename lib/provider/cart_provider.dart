import 'package:flutter/material.dart';

class CartProvider with ChangeNotifier {
  int _cartItemCount = 0;

  int get itemCount => _cartItemCount;

  void addItem() {
    _cartItemCount++;
    notifyListeners();
  }
}
