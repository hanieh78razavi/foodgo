import 'package:flutter/material.dart';
import 'cart.dart';

class CartCustomizationPage extends StatefulWidget {
  final String productName;
  final String imagePath;
  final double unitPrice;

  const CartCustomizationPage({
    super.key,
    this.productName = "سبد خرید",
    this.imagePath = 'assets/burger1.png',
    this.unitPrice = 8.99,
  });

  @override
  State<CartCustomizationPage> createState() => _CartCustomizationPageState();
}

class _CartCustomizationPageState extends State<CartCustomizationPage> {
  double spicyLevel = 0.3;
  int quantity = 2;

  List<String> toppings = ["Tomato", "Onions", "Pickles", "Bacons"];
  List<String> sides = ["Fries", "Coleslaw", "Salad", "Onion"];

  void removeTopping(String item) {
    setState(() => toppings.remove(item));
  }

  void removeSide(String item) {
    setState(() => sides.remove(item));
  }

  double get totalPrice => widget.unitPrice * quantity;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.productName),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            // تصویر محصول
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  widget.imagePath,
                  height: 180,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // اسلایدر تندی
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text("تندی", style: TextStyle(fontWeight: FontWeight.bold)),
                Text("Mild - Hot", style: TextStyle(color: Colors.grey)),
              ],
            ),
            Slider(
              value: spicyLevel,
              onChanged: (value) => setState(() => spicyLevel = value),
              activeColor: Colors.red,
              inactiveColor: Colors.red.shade100,
            ),

            // تعداد
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "تعداد",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove_circle_outline),
                      onPressed: () {
                        if (quantity > 1) setState(() => quantity--);
                      },
                    ),
                    Text(
                      quantity.toString(),
                      style: const TextStyle(fontSize: 16),
                    ),
                    IconButton(
                      icon: const Icon(Icons.add_circle_outline),
                      onPressed: () {
                        if (quantity < 5) setState(() => quantity++);
                      },
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 24),

            // تاپینگ‌ها
            const Text(
              "Toppings",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: toppings.map((item) {
                return Chip(
                  label: Text(item),
                  deleteIcon: const Icon(
                    Icons.remove_circle,
                    color: Colors.red,
                  ),
                  onDeleted: () => removeTopping(item),
                  backgroundColor: Colors.grey.shade200,
                );
              }).toList(),
            ),

            const SizedBox(height: 24),
            // سایدها
            const Text(
              "Sides",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: sides.map((item) {
                return Chip(
                  label: Text(item),
                  deleteIcon: const Icon(
                    Icons.remove_circle,
                    color: Colors.red,
                  ),
                  onDeleted: () => removeSide(item),
                  backgroundColor: Colors.grey.shade200,
                );
              }).toList(),
            ),

            const SizedBox(height: 32),

            // قیمت و دکمه سفارش
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "مجموع: \$${totalPrice.toStringAsFixed(2)}",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    CartModel().addItem(
                      productName: widget.productName,
                      imagePath: widget.imagePath,
                      unitPrice: widget.unitPrice,
                      quantity: quantity,
                    );
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Added to cart")),
                    );
                  },
                  child: const Text("ORDER NOW"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
