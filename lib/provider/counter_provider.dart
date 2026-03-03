import 'package:flutter/material.dart';

class CounterProvider extends ChangeNotifier {
  int _counter = 100;

  int get counter => _counter;

  void increment() {
    _counter += 10;
    notifyListeners();
  }

  void decrement() {
    if (_counter > 10) {
      _counter -= 10;
      notifyListeners();
    }
  }
}
