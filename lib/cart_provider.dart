import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'cart_item.dart';
import 'product.dart';

class CartProvider extends ChangeNotifier {
  final Box _cartBox = Hive.box('cart');
  List<CartItem> _cartItems = [];

  List<CartItem> get cartItems => _cartItems;

  CartProvider() {
    loadCart();
  }

  void loadCart() {
    _cartItems = _cartBox.values.map((item) => item as CartItem).toList();
    notifyListeners();
  }

  void addItem(Product product) {
    var existingItemIndex = _cartItems.indexWhere((item) => item.product.id == product.id);
    if (existingItemIndex >= 0) {
      _cartItems[existingItemIndex].quantity += 1;
      _cartItems[existingItemIndex].save();
    } else {
      var newItem = CartItem(product: product);
      _cartBox.add(newItem);
      _cartItems.add(newItem);
    }
    notifyListeners();
  }

  void increaseQuantity(int index) {
    _cartItems[index].quantity += 1;
    _cartItems[index].save();
    notifyListeners();
  }

  void decreaseQuantity(int index) {
    if (_cartItems[index].quantity > 1) {
      _cartItems[index].quantity -= 1;
      _cartItems[index].save();
    } else {
      _cartItems[index].delete();
      _cartItems.removeAt(index);
    }
    notifyListeners();
  }

  double get totalPrice {
    return _cartItems.fold(0, (sum, item) => sum + (item.product.price * item.quantity));
  }
  void clearCart() {
    _cartBox.clear();
    _cartItems.clear();
    notifyListeners();
  }
}