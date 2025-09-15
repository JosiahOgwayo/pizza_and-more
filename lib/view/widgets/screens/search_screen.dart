import 'package:flutter/material.dart';
// Removed invalid import for 'joe_pizza/screens/menu_screen.dart'
import 'package:pizza_and_more/view/widgets/screens/menu_screen.dart';

class PizzaSearchDelegate extends SearchDelegate<String> {
  final List<Map<String, dynamic>> _menuItems = [
    {'id': 'p1', 'name': 'Margherita Pizza', 'category': 'Pizza', 'price': 12.99, 'imageUrl': 'https://images.pexels.com/photos/825661/pexels-photo-825661.jpeg'},
    {'id': 'p2', 'name': 'Pepperoni Pizza', 'category': 'Pizza', 'price': 14.99, 'imageUrl': 'https://images.pexels.com/photos/2147491/pexels-photo-2147491.jpeg'},
    {'id': 'p3', 'name': 'Vegetarian Pizza', 'category': 'Pizza', 'price': 13.99, 'imageUrl': 'https://images.pexels.com/photos/315755/pexels-photo-315755.jpeg'},
    {'id': 'p4', 'name': 'Hawaiian Pizza', 'category': 'Pizza', 'price': 15.99, 'imageUrl': 'https://images.pexels.com/photos/1049620/pexels-photo-1049620.jpeg'},
    {'id': 's1', 'name': 'Caesar Salad', 'category': 'Salads', 'price': 8.99, 'imageUrl': 'https://images.pexels.com/photos/2097090/pexels-photo-2097090.jpeg'},
    {'id': 's2', 'name': 'Greek Salad', 'category': 'Salads', 'price': 9.99, 'imageUrl': 'https://images.pexels.com/photos/1211887/pexels-photo-1211887.jpeg'},
    {'id': 'pa1', 'name': 'Spaghetti Carbonara', 'category': 'Pasta', 'price': 11.99, 'imageUrl': 'https://images.pexels.com/photos/1279330/pexels-photo-1279330.jpeg'},
    {'id': 'pa2', 'name': 'Fettuccine Alfredo', 'category': 'Pasta', 'price': 12.99, 'imageUrl': 'https://images.pexels.com/photos/8500/food-dinner-pasta-spaghetti-8500.jpg'},
    {'id': 'pa3', 'name': 'Penne Arrabiata', 'category': 'Pasta', 'price': 10.99, 'imageUrl': 'https://images.pexels.com/photos/1487511/pexels-photo-1487511.jpeg'},
  ];

  final List<String> _categories = ['Pizza', 'Pasta', 'Salads'];

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          if (query.isEmpty) {
            close(context, '');
          } else {
            query = '';
          }
        },
      )
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, '');
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    if (_categories.contains(query)) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => MenuScreen(initialCategory: query),
        ),
      );
      return Container();
    }

    final results = _menuItems
        .where((item) => item['name'].toLowerCase().contains(query.toLowerCase()))
        .toList();

    if (results.isEmpty) {
      return const Center(child: Text('No items found'));
    }

    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        final item = results[index];
        return ListTile(
          leading: Image.network(
            item['imageUrl'],
            width: 50,
            height: 50,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => const Icon(Icons.fastfood),
          ),
          title: Text(item['name']),
          subtitle: Text('\$${item['price']} • ${item['category']}'),
          onTap: () {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (context) => MenuScreen(initialCategory: item['category']),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final suggestions = query.isEmpty
        ? _categories
        : [
            ..._categories.where((cat) => cat.toLowerCase().contains(query.toLowerCase())),
            ..._menuItems
                .where((item) => item['name'].toLowerCase().contains(query.toLowerCase()))
                .map((item) => item['name']),
          ];

    if (suggestions.isEmpty) {
      return const Center(child: Text('No suggestions found'));
    }

    return ListView.builder(
      itemCount: suggestions.length,
      itemBuilder: (context, index) {
        final suggestion = suggestions[index];
        final isCategory = _categories.contains(suggestion);
        final item = isCategory ? null : _menuItems.firstWhere((item) => item['name'] == suggestion);

        return ListTile(
          leading: Icon(isCategory ? Icons.category : Icons.search),
          title: Text(suggestion),
          subtitle: isCategory ? null : Text('\$${item?['price']}'),
          trailing: isCategory ? null : const Icon(Icons.chevron_right),
          onTap: () {
            if (isCategory) {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(
                  builder: (context) => MenuScreen(initialCategory: suggestion),
                ),
              );
            } else {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(
                  builder: (context) => MenuScreen(initialCategory: item?['category']),
                ),
              );
            }
          },
        );
      },
    );
  }

  @override
  ThemeData appBarTheme(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return theme.copyWith(
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.blue,
        iconTheme: theme.primaryIconTheme.copyWith(color: Colors.white),
      ),
      inputDecorationTheme: InputDecorationTheme(
        hintStyle: theme.textTheme.titleMedium?.copyWith(color: Colors.white70),
        border: InputBorder.none,
      ),
      textTheme: theme.textTheme.copyWith(
        titleMedium: theme.textTheme.titleMedium?.copyWith(color: Colors.white),
      ),
    );
  }
}
