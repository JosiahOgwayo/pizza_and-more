// lib/widgets/menu_preview_grid.dart
// ignore_for_file: unused_import

import 'package:flutter/widgets.dart';
import 'package:pizza_and_more/view/widgets/widgets/menu_item_card.dart';


class MenuPreviewGrid extends StatelessWidget {
  const MenuPreviewGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 4,
        mainAxisSpacing: 4,
        childAspectRatio: 1.2,
      ),
      itemCount: 1,
      itemBuilder: (context, index) {
        return menuItemCard(
          id: 'p${index + 1}',
          name: 'Authentic Pizza Dish',
          price: 12.99,
          imageUrl: 'https://images.openai.com/thumbnails/url/iThFZHicu1mUUVJSUGylr5-al1xUWVCSmqJbkpRnoJdeXJJYkpmsl5yfq5-Zm5ieWmxfaAuUsXL0S7F0Tw5MSUovN9LNrTLxD0qu0PUKN8hwykrKTUnydkvOyTA3KQnyKin0qQxKNi7INIxITMxOMXEuMksMNi5RKwYAzpUpYw',
        );
      },

    );
  }

  dynamic menuItemCard({
    required String id,
    required String name,
    required double price,
    required String imageUrl,
    }
    ) {
    return menuItemCard(
      id: id,
      name: name,
      price: price,
      imageUrl: imageUrl,
    );
    }
}
