import 'package:flutter/material.dart';

class Multi with ChangeNotifier {
  // Use proper typing for clarity and safety
  List<Map> favrts = [];

  List<Map> get favrt => favrts;

  void addtofvrt(String name, String image) {
    final existingIndex = favrt.indexWhere((item) => item['name'] == name);
    if (existingIndex != -1) {
      favrt.removeAt(existingIndex); // Remove if exists (un-favorite)
    } else {
      favrt.add({'name': name, 'image': image}); // Add if not already in
    }
    notifyListeners();
  }

  // bool isFavorite(String name) {
  //   return _favrts.any((item) => item['name'] == name);
  // }
}
