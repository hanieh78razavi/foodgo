import 'package:flutter/material.dart';
import 'cart_customization.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductOnePage extends StatelessWidget {
  final String title;
  final String subtitle;
  final String imagePath;
  final double rating;
  final double price;

  const ProductOnePage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.rating,
    required this.price,
  });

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
                imagePath,
                height: 220,
                width: double.infinity,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 16),
            Text(title, style: GoogleFonts.pacifico(fontSize: 28)),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.star, color: Colors.orange, size: 18),
                const SizedBox(width: 4),
                Text(rating.toStringAsFixed(1)),
                const SizedBox(width: 8),
                const Text('•'),
                const SizedBox(width: 8),
                Text(subtitle),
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
                  children: [
                    const Text('Price', style: TextStyle(color: Colors.grey)),
                    const SizedBox(height: 4),
                    Text(
                      '\$${price.toStringAsFixed(2)}',
                      style: const TextStyle(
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
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CartCustomizationPage(
                            productName: title,
                            imagePath: imagePath,
                            unitPrice: price,
                          ),
                        ),
                      );
                    },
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
