import 'package:flutter/material.dart';

class AboutUsSection extends StatefulWidget {
  const AboutUsSection({super.key});

  @override
  State<AboutUsSection> createState() => _AboutUsSectionState();
}

class _AboutUsSectionState extends State<AboutUsSection> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("About Us"),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              "Welcome to Pizza & More",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 16),
            Text(
              "Founded by Josh and located in the heart of Kilimani, Nairobi, "
              "Pizza & More is passionate about serving authentic pizza, fresh pasta, "
              "crisp salads, and refreshing juices — all crafted with care from the finest ingredients.",
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            SizedBox(height: 12),
            Text(
              "At Pizza & More, we believe great food is more than a meal — it’s an experience. "
              "Whether you’re sharing a pizza with friends, grabbing a quick lunch, or enjoying "
              "a relaxed evening out, we’re here to make every bite memorable.",
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            SizedBox(height: 12),
            Text(
              "Can’t make it to Kilimani? We’ve got you covered — we offer fast delivery within "
              "Nairobi and to neighboring towns, bringing our delicious flavors right to your doorstep.",
              style: TextStyle(fontSize: 16, height: 1.5, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 20),
            Text(
              "Step in for the flavor, stay for the warmth — "
              "this is where Nairobi comes together to eat, laugh, and feel at home.",
              style: TextStyle(fontSize: 16, height: 1.5, fontStyle: FontStyle.italic),
            ),
          ],
        ),
      ),
    );
  }
}
