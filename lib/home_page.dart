import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hasanbaba/product_one.dart';
import 'package:hasanbaba/cart_page.dart';
import 'package:hasanbaba/profile_screen.dart';

class _FoodItemData {
  final int id;
  final String title;
  final String subtitle;
  final String imagePath;
  final double rating;
  final _Category category;
  final double price;

  const _FoodItemData({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.rating,
    required this.category,
    required this.price,
  });
}

enum _Category { all, combos, sliders, classics }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  final Set<int> _favoriteIndices = <int>{};
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  _Category _selectedCategory = _Category.all;

  final List<_FoodItemData> _items = const [
    _FoodItemData(
      id: 0,
      title: 'Cheeseburger',
      subtitle: "Wendy's Burger",
      imagePath: 'assets/burger1.png',
      rating: 4.9,
      category: _Category.classics,
      price: 8.99,
    ),
    _FoodItemData(
      id: 1,
      title: 'Veggie Burger',
      subtitle: 'Hamburger',
      imagePath: 'assets/burger2.png',
      rating: 4.8,
      category: _Category.sliders,
      price: 7.49,
    ),
    _FoodItemData(
      id: 2,
      title: 'Chicken Burger',
      subtitle: 'Hamburger',
      imagePath: 'assets/burger1.png',
      rating: 4.6,
      category: _Category.combos,
      price: 9.49,
    ),
    _FoodItemData(
      id: 3,
      title: 'Fried Chicken Burger',
      subtitle: 'Hamburger',
      imagePath: 'assets/burger2.png',
      rating: 4.5,
      category: _Category.combos,
      price: 9.99,
    ),
    _FoodItemData(
      id: 4,
      title: 'BBQ Bacon Burger',
      subtitle: 'Smoky & Crispy',
      imagePath: 'assets/burger1.png',
      rating: 4.7,
      category: _Category.classics,
      price: 10.49,
    ),
    _FoodItemData(
      id: 5,
      title: 'Mushroom Swiss Burger',
      subtitle: 'Creamy Swiss',
      imagePath: 'assets/burger2.png',
      rating: 4.4,
      category: _Category.sliders,
      price: 8.49,
    ),
    _FoodItemData(
      id: 6,
      title: 'Double Patty Burger',
      subtitle: 'Extra Juicy',
      imagePath: 'assets/burger1.png',
      rating: 4.8,
      category: _Category.combos,
      price: 11.49,
    ),
    _FoodItemData(
      id: 7,
      title: 'Spicy Jalapeño Burger',
      subtitle: 'Hot & Zesty',
      imagePath: 'assets/burger2.png',
      rating: 4.3,
      category: _Category.sliders,
      price: 9.29,
    ),
    _FoodItemData(
      id: 8,
      title: 'Avocado Burger',
      subtitle: 'Fresh & Creamy',
      imagePath: 'assets/burger1.png',
      rating: 4.6,
      category: _Category.classics,
      price: 9.79,
    ),
    _FoodItemData(
      id: 9,
      title: 'Blue Cheese Burger',
      subtitle: 'Bold Flavor',
      imagePath: 'assets/burger2.png',
      rating: 4.2,
      category: _Category.classics,
      price: 10.99,
    ),
    _FoodItemData(
      id: 10,
      title: 'Turkey Burger',
      subtitle: 'Lean & Tasty',
      imagePath: 'assets/burger1.png',
      rating: 4.1,
      category: _Category.sliders,
      price: 8.19,
    ),
    _FoodItemData(
      id: 11,
      title: 'Crispy Fish Burger',
      subtitle: 'Golden Fried',
      imagePath: 'assets/burger2.png',
      rating: 4.0,
      category: _Category.combos,
      price: 9.59,
    ),
    _FoodItemData(
      id: 12,
      title: 'Chipotle Burger',
      subtitle: 'Smoky Heat',
      imagePath: 'assets/burger1.png',
      rating: 4.4,
      category: _Category.combos,
      price: 9.69,
    ),
    _FoodItemData(
      id: 13,
      title: 'Classic House Burger',
      subtitle: 'House Special',
      imagePath: 'assets/burger2.png',
      rating: 4.7,
      category: _Category.classics,
      price: 8.99,
    ),
  ];

  List<_FoodItemData> get _filteredItems {
    final String q = _searchQuery.trim().toLowerCase();
    List<_FoodItemData> base = _items;
    if (q.isNotEmpty) {
      base = base
          .where(
            (it) =>
                it.title.toLowerCase().contains(q) ||
                it.subtitle.toLowerCase().contains(q),
          )
          .toList();
    }
    if (_selectedCategory != _Category.all) {
      base = base.where((it) => it.category == _selectedCategory).toList();
    }
    return base;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange.shade50,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // هدر بالا
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Foodgo',
                    style: GoogleFonts.pacifico(
                      fontSize: 32,
                      color: Colors.orange.shade800,
                    ),
                  ),
                  InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ProfileScreen(),
                        ),
                      );
                    },
                    child: const CircleAvatar(
                      radius: 20,
                      child: Icon(Icons.person),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              const Text(
                'Order your favourite food!',
                style: TextStyle(fontSize: 16, color: Colors.black87),
              ),

              const SizedBox(height: 16),

              // نوار جستجو
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search',
                  prefixIcon: Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                controller: _searchController,
                onChanged: (value) => setState(() => _searchQuery = value),
              ),

              const SizedBox(height: 16),

              // فیلتر دسته‌بندی
              SizedBox(
                height: 40,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildCategoryChip(
                      'All',
                      _selectedCategory == _Category.all,
                      onTap: () =>
                          setState(() => _selectedCategory = _Category.all),
                    ),
                    _buildCategoryChip(
                      'Combos',
                      _selectedCategory == _Category.combos,
                      onTap: () =>
                          setState(() => _selectedCategory = _Category.combos),
                    ),
                    _buildCategoryChip(
                      'Sliders',
                      _selectedCategory == _Category.sliders,
                      onTap: () =>
                          setState(() => _selectedCategory = _Category.sliders),
                    ),
                    _buildCategoryChip(
                      'Classics',
                      _selectedCategory == _Category.classics,
                      onTap: () => setState(
                        () => _selectedCategory = _Category.classics,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // لیست غذاها (عمومی یا موردعلاقه‌ها بسته به تب انتخابی)
              Expanded(
                child: Builder(
                  builder: (context) {
                    final List<_FoodItemData> source = _currentIndex == 1
                        ? _filteredItems
                              .where((it) => _favoriteIndices.contains(it.id))
                              .toList()
                        : _filteredItems;
                    if (source.isEmpty) {
                      return const Center(child: Text('No items found'));
                    }
                    return ListView.builder(
                      itemCount: source.length,
                      itemBuilder: (context, index) {
                        final item = source[index];
                        return _buildFoodItem(
                          item.title,
                          item.subtitle,
                          item.imagePath,
                          item.rating,
                          isFavorite: _favoriteIndices.contains(item.id),
                          onFavoriteTap: () {
                            setState(() {
                              _favoriteIndices.contains(item.id)
                                  ? _favoriteIndices.remove(item.id)
                                  : _favoriteIndices.add(item.id);
                            });
                          },
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ProductOnePage(
                                  title: item.title,
                                  subtitle: item.subtitle,
                                  imagePath: item.imagePath,
                                  rating: item.rating,
                                  price: item.price,
                                ),
                              ),
                            );
                          },
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),

      // نوار پایین
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        currentIndex: _currentIndex,
        onTap: (index) {
          if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CartPage()),
            );
            return;
          }
          setState(() => _currentIndex = index);
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_outline),
            label: 'Add',
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChip(
    String label,
    bool selected, {
    VoidCallback? onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        selectedColor: Colors.orange,
        backgroundColor: Colors.white,
        labelStyle: TextStyle(color: selected ? Colors.white : Colors.black),
        onSelected: (_) => onTap?.call(),
      ),
    );
  }

  Widget _buildFoodItem(
    String title,
    String subtitle,
    String imagePath,
    double rating, {
    VoidCallback? onTap,
    bool isFavorite = false,
    VoidCallback? onFavoriteTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Image.asset(imagePath, width: 80),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(subtitle, style: const TextStyle(color: Colors.grey)),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.orange, size: 16),
                      Text(rating.toString()),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              icon: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: Colors.orange,
              ),
              onPressed: onFavoriteTap,
            ),
          ],
        ),
      ),
    );
  }
}
