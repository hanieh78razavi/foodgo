import 'package:flutter/foundation.dart';

class CartItem {
  final String productName;
  final String imagePath;
  final double unitPrice;
  int quantity;

  CartItem({
    required this.productName,
    required this.imagePath,
    required this.unitPrice,
    this.quantity = 1,
  });

  double get totalPrice => unitPrice * quantity;
}

class CartModel extends ChangeNotifier {
  static final CartModel _instance = CartModel._internal();
  factory CartModel() => _instance;
  CartModel._internal();

  final List<CartItem> _items = <CartItem>[];

  List<CartItem> get items => List.unmodifiable(_items);

  double get total => _items.fold(0.0, (sum, it) => sum + it.totalPrice);

  void addItem({
    required String productName,
    required String imagePath,
    required double unitPrice,
    int quantity = 1,
  }) {
    final int index = _items.indexWhere((it) => it.productName == productName);
    if (index >= 0) {
      _items[index].quantity += quantity;
    } else {
      _items.add(
        CartItem(
          productName: productName,
          imagePath: imagePath,
          unitPrice: unitPrice,
          quantity: quantity,
        ),
      );
    }
    notifyListeners();
  }

  void removeItem(String productName) {
    _items.removeWhere((it) => it.productName == productName);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
