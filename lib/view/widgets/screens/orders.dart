// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pizza_and_more/providers/cart_provider.dart';
import 'search_screen.dart';

class MenuScreen extends StatefulWidget {
  final String? initialCategory;

  const MenuScreen({super.key, this.initialCategory});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  late String _selectedCategory;
  final List<String> _categories = ['Pizza', 'Pasta', 'Salads'];

  final Map<String, List<Map<String, dynamic>>> _menuItems = {
    'Pizza': [
      {
        'id': 'p1',
        'name': 'Margherita Pizza',
        'price': 212.99,
        'imageUrl': 'https://images.pexels.com/photos/825661/pexels-photo-825661.jpeg?auto=compress&cs=tinysrgb&w=200',
        'description': 'Classic tomato sauce, mozzarella, and basil',
      },
      {
        'id': 'p2',
        'name': 'Pepperoni Pizza',
        'price': 214.99,
        'imageUrl': 'https://images.pexels.com/photos/2147491/pexels-photo-2147491.jpeg?auto=compress&cs=tinysrgb&w=200',
        'description': 'Spicy pepperoni with extra cheese',
      },

      {
        'id': 'p4',
        'name': 'Veggie Pizza',
        'price': 113.99,
        'imageUrl': 'https://images.pexels.com/photos/315755/pexels-photo-315755.jpeg?auto=compress&cs=tinysrgb&w=200',
        'description': 'Loaded with fresh vegetables',
      },
      {
        'id': 'p5',
        'name': 'Hawaiian Pizza',
        'price': 114.49,
        'imageUrl': 'https://images.pexels.com/photos/1640774/pexels-photo-1640774.jpeg?auto=compress&cs=tinysrgb&w=200',
        'description': 'Ham and pineapple combination',
      },
    ],
    'Pasta': [
      {
        'id': 'pa1',
        'name': 'Spaghetti Carbonara',
        'price': 211.99,
        'imageUrl': 'https://images.pexels.com/photos/1279330/pexels-photo-1279330.jpeg?auto=compress&cs=tinysrgb&w=200',
        'description': 'Creamy pasta with pancetta and egg',
      },
      {
        'id': 'pa2',
        'name': 'Penne Alfredo',
        'price': 212.49,
        'imageUrl': 'https://images.pexels.com/photos/675951/pexels-photo-675951.jpeg?auto=compress&cs=tinysrgb&w=200',
        'description': 'Creamy Alfredo sauce with penne pasta',
      },
      {
        'id': 'pa3',
        'name': 'Lasagna',
        'price': 113.99,
        'imageUrl': 'https://images.pexels.com/photos/853006/pexels-photo-853006.jpeg?auto=compress&cs=tinysrgb&w=200',
        'description': 'Layered pasta with meat and cheese',
      },
      {
        'id': 'pa4',
        'name': 'Pesto Pasta',
        'price': 210.99,
        'imageUrl': 'https://images.pexels.com/photos/1435894/pexels-photo-1435894.jpeg?auto=compress&cs=tinysrgb&w=200',
        'description': 'Fresh pesto sauce over spaghetti',
      },
      {
        'id': 'pa5',
        'name': 'Seafood Pasta',
        'price': 115.99,
        'imageUrl': 'https://images.pexels.com/photos/566566/pexels-photo-566566.jpeg?auto=compress&cs=tinysrgb&w=200',
        'description': 'Shrimp and scallops in white sauce',
      },
    ],
    'Salads': [
      {
        'id': 's1',
        'name': 'Caesar Salad',
        'price': 238.99,
        'imageUrl': 'https://images.pexels.com/photos/2097090/pexels-photo-2097090.jpeg?auto=compress&cs=tinysrgb&w=200',
        'description': 'Romaine lettuce with Caesar dressing',
      },
      {
        'id': 's2',
        'name': 'Greek Salad',
        'price': 219.49,
        'imageUrl': 'https://images.pexels.com/photos/616833/pexels-photo-616833.jpeg?auto=compress&cs=tinysrgb&w=200',
        'description': 'Tomatoes, cucumbers, olives, and feta',
      },
      {
    'id': 's3',
    'name': 'Garden Salad',
    'price': 107.99,
    'imageUrl': 'https://images.pexels.com/photos/1640777/pexels-photo-1640777.jpeg?auto=compress&cs=tinysrgb&w=200',
    'description': 'A healthy mix of fresh lettuce, tomatoes, cucumbers, and carrots.',
  },
  {
    'id': 's4',
    'name': 'Avocado Salad',
    'price': 210.49,
    'imageUrl': 'https://images.pexels.com/photos/1640776/pexels-photo-1640776.jpeg?auto=compress&cs=tinysrgb&w=200',
    'description': 'Sliced avocado served with mixed greens, lime, and olive oil dressing.',
  },

    ],
  };

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategory ?? _categories[0];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              showSearch(
                context: context,
                delegate: PizzaSearchDelegate(),
              );
            },
          ),
          Consumer<CartProvider>(
            builder: (context, cart, child) => Badge(
              label: Text(cart.itemCount.toString()),
              child: IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.pushNamed(context, '/cart');
                },
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final category = _categories[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: _selectedCategory == category,
                    onSelected: (selected) {
                      setState(() {
                        _selectedCategory = category;
                      });
                    },
                    selectedColor: Theme.of(context).primaryColor,
                    labelStyle: TextStyle(
                      color: _selectedCategory == category ? Colors.white : Colors.black,
                    ),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: _menuItems[_selectedCategory] == null || _menuItems[_selectedCategory]!.isEmpty
                ? const Center(child: Text('No items in this category'))
                : GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.75,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                    ),
                    itemCount: _menuItems[_selectedCategory]!.length,
                    itemBuilder: (context, index) {
                      final item = _menuItems[_selectedCategory]![index];
                      return Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                              child: Image.network(
                                item['imageUrl'],
                                height: 120,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item['name'],
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Text(
                                    'Ksh${item['price'].toStringAsFixed(2)}',
                                    style: const TextStyle(color: Colors.green, fontSize: 14),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8.0),
                              child: ElevatedButton(
                                onPressed: () async {
                                  final cartProvider = Provider.of<CartProvider>(context, listen: false);
                                  try {

                                    await cartProvider.addToCartBackend(
                                      userId: 1,
                                      productId: item['id'],
                                      quantity: 1,
                                      item: item,
                                    );
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Added to cart!')),
                                    );
                                  } catch (e) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text('Failed to add to cart: $e')),
                                    );
                                  }
                                },
                                child: const Text('Add to Cart'),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
