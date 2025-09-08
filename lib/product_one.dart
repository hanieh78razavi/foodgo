import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductOnePage extends StatelessWidget {
  const ProductOnePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Product', style: GoogleFonts.pacifico()),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                'assets/burger1.png',
                height: 220,
                width: double.infinity,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Cheeseburger Deluxe',
              style: GoogleFonts.pacifico(fontSize: 28),
            ),
            const SizedBox(height: 8),
            Row(
              children: const [
                Icon(Icons.star, color: Colors.orange, size: 18),
                SizedBox(width: 4),
                Text('4.9'),
                SizedBox(width: 8),
                Text('•'),
                SizedBox(width: 8),
                Text("Wendy's Burger"),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'A juicy grilled beef patty topped with melted cheddar cheese, fresh lettuce, ripe tomatoes, and our special sauce. Served on a toasted sesame bun.',
              style: TextStyle(fontSize: 16, height: 1.5),
              textAlign: TextAlign.start,
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Price', style: TextStyle(color: Colors.grey)),
                    SizedBox(height: 4),
                    Text(
                      '\$8.99',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  width: 160,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {},
                    icon: const Icon(Icons.shopping_bag_outlined),
                    label: const Text('Add to cart'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
