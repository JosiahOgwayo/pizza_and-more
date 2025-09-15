import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class CartItem {
  final String id;
  final String name;
  final double price;
  final String imageUrl;
  int quantity;

  CartItem({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    this.quantity = 1,
  });
}

class CartProvider extends ChangeNotifier {
  // List to store cart items
  final List<CartItem> _items = [];
  final List<Map<String, dynamic>> _cartItems = []; // For Map-based cart items

  // Getter for CartItem-based items
  List<CartItem> get items => _items;

  // Getter for Map-based cart items
  List<Map<String, dynamic>> get cartItems => _cartItems;

  // Total item count
  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  // Total price calculation
  double get totalAmount => _items.fold(0, (sum, item) => sum + (item.price * item.quantity));

  // Add item to cart (CartItem-based)
  void addItem(String productId, String name, double price, String imageUrl) {
    final existingIndex = _items.indexWhere((item) => item.id == productId);
    if (existingIndex >= 0) {
      _items[existingIndex].quantity++;
    } else {
      _items.add(CartItem(
        id: productId,
        name: name,
        price: price,
        imageUrl: imageUrl,
      ));
    }
    notifyListeners();
  }

  // Add item to cart via backend
  Future<void> addToCartBackend({
    required int userId,
    required String productId,
    required int quantity,
    required Map<String, dynamic> item,
  }) async {
    final url = Uri.parse('http://localhost/security_application/backend/api/cart.php');
    final body = jsonEncode({
      'user_id': userId,
      'product_id': int.tryParse(productId) ?? 0,
      'quantity': quantity,
    });
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: body,
    );
    if (response.statusCode == 200) {
      // Optionally parse response and update local cart
      addToCart(item);
    } else {
      throw Exception('Failed to add to cart');
    }
  }

  // Add item to cart (Map-based)
  void addToCart(Map<String, dynamic> item) {
    _cartItems.add(item);
    notifyListeners();
  }

  // Remove item from cart
  void removeItem(String productId) {
    final existingIndex = _items.indexWhere((item) => item.id == productId);
    if (existingIndex >= 0) {
      if (_items[existingIndex].quantity > 1) {
        _items[existingIndex].quantity--;
      } else {
        _items.removeAt(existingIndex);
      }
      notifyListeners();
    }
  }

  // Clear all items from the cart
  void clear() {
    _items.clear();
    _cartItems.clear(); // Clear Map-based cart items
    notifyListeners();
  }
}
