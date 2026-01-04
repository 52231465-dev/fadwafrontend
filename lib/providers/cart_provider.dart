import 'package:flutter/material.dart';
import '../models/product.dart';

class CartProvider with ChangeNotifier {
  int _itemsCount = 0;
  int get itemsCount => _itemsCount;
  void addItem() {
    _itemsCount++;
    notifyListeners();
  }

  void addToCart(Product product) {}
}
