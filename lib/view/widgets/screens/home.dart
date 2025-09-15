import 'package:flutter/material.dart';
import 'package:pizza_and_more/view/widgets/widgets/about_us_section.dart';
import '../widgets/menu_preview_grid.dart';
import '../widgets/testimonial_section.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title
          const Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'OUR STANDOUT PRODUCTS',
              style: TextStyle(
                fontSize: 24,
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // Menu Preview Grid
          const MenuPreviewGrid(),

          // Spacing
          const SizedBox(height: 20),

          //About us  Section
          //const AboutUsSection(),

          // Testimonials Section
          const TestimonialSection(),
        ],
      ),
    );
  }
}
