// ignore_for_file: unused_import, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pizza_and_more/view/widgets/widgets/about_us_section.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:pizza_and_more/configs/mycolors.dart';
import 'package:pizza_and_more/controller/homescreen_controller.dart';
import 'package:pizza_and_more/view/widgets/screens/orders.dart'; // Ensure this file defines an Orders widget
import 'home.dart';
import 'products.dart';
import 'profile/profile.dart';
import '../widgets/menu_preview_grid.dart';
import '../widgets/testimonial_section.dart';
import 'cart_screen.dart';
import 'menu_screen.dart' as menu_screen;
import 'search_screen.dart';


List<Widget> myScreens = [
  Dashboard(),
  Products(),
  MenuScreen(),
  Profile(),
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final int _cartItemCount = 3; // Example cart item count
  final HomeScreenController homeScreenController = Get.put(HomeScreenController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("TRUE-BLUE PIZZA AND MORE"),
        backgroundColor: Colors.blue,
        actions: [
          // Search Button
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              showSearch(
                context: context,
                delegate: PizzaSearchDelegate(),
              );
            },
          ),
          // Cart Button with Badge
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const CartScreen()),
                  );
                },
              ),
              if (_cartItemCount > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      '$_cartItemCount',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      drawer: _buildNavigationDrawer(context),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.category_rounded),
              label: "Products",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.list),
              label: "Menu",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: "Profile",
            ),
          ],
          backgroundColor: Colors.blue,
          unselectedItemColor: mainColor,
          selectedItemColor: secondColor,
          showSelectedLabels: true,
          currentIndex: homeScreenController.selectedScreenIndex.value,
          onTap: (index) => homeScreenController.updateSelectedIndex(index),
        ),
      ),
      body: Obx(
        () => myScreens[homeScreenController.selectedScreenIndex.value],
      ),
    );
  }

  Drawer _buildNavigationDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // Drawer Header
          DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.blue,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.network(
                    'https://via.placeholder.com/100',
                    width: 40,
                    height: 40,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => const Icon(Icons.image_not_supported, size: 40),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'JOSH\'S PIZZA',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Since 2025',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),

          // Navigation Items
          ListTile(
            leading: const Icon(Icons.home, color: Colors.black54),
            title: const Text('Home'),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.restaurant, color: Colors.black54),
            title: const Text('Menu'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const menu_screen.MenuScreen(),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.search, color: Colors.black54),
            title: const Text('Search'),
            onTap: () {
              Navigator.pop(context);
              showSearch(
                context: context,
                delegate: PizzaSearchDelegate(),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.shopping_cart, color: Colors.black54),
            title: const Text('Cart'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CartScreen(),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.info, color: Colors.black54),
            title: const Text('About Us'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AboutUsSection(),
                )
              );


            },
          ),

          const Divider(),

          // Contact Section
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Text(
              'CONTACT US',
              style: TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.phone, color: Colors.black54),
            title: const Text('(254) 792-708654'),
            onTap: () => _launchCall('0792708654'),
          ),
          ListTile(
            leading: const Icon(Icons.location_on, color: Colors.black54),
            title: const Text('Kilimani, NAIROBI'),
            onTap: () => _launchMaps('Josh\'s Pizza, NAIROBI'),
          ),
        ],
      ),
    );
  }

  Future<void> _launchCall(String phone) async {
    final url = 'tel:$phone';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    }
  }

  Future<void> _launchMaps(String query) async {
    final url = 'https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(query)}';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    }
  }
}
