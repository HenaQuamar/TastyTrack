// import 'package:flutter/material.dart';
// import 'package:tastytrack/helper_class/cart_helper_screen.dart';
// import 'package:tastytrack/modal/cart_modal.dart';
//
//
//
// class CartProvider with ChangeNotifier {
//   List<CartItem> _items = [];
//
//   List<CartItem> get items => _items;
//
//   double get totalAmount {
//     double total = 0;
//     _items.forEach((item) {
//       total += item.price * item.quantity;
//     });
//     return total;
//   }
//
//   Future<void> loadCartItems() async {
//     _items = await CartDBHelper().getCartItems();
//     notifyListeners();
//   }
//
//   Future<void> addToCart(CartItem item) async {
//
//     int index = _items.indexWhere((element) => element.id == item.id);
//     if (index >= 0) {
//
//       _items[index].quantity += item.quantity;
//       await CartDBHelper().updateCartItem(_items[index]);
//
//     } else {
//       await CartDBHelper().insertCartItem(item);
//     }
//     await loadCartItems();
//   }
//
//
//   Future<void> updateQuantity(int id, int qty) async {
//
//     final index = _items.indexWhere((item) => item.id == id);
//     if (index >= 0) {
//
//       CartItem updatedItem = _items[index];
//       updatedItem.quantity = qty;
//
//
//       await CartDBHelper().updateCartItem(updatedItem);
//
//
//       await loadCartItems();
//     }
//   }
//
//
//   Future<void> removeFromCart(int id) async {
//     await CartDBHelper().deleteCartItem(id);
//     await loadCartItems();
//   }
//
//   Future<void> clearCart() async {
//     await CartDBHelper().clearCart();
//     await loadCartItems();
//   }
// }
