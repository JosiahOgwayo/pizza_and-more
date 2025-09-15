// lib/widgets/testimonial_section.dart
import 'package:flutter/material.dart';

class TestimonialSection extends StatelessWidget {
  const TestimonialSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'VOICES FROM OUR CUSTOMERS SAY',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 220,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _testimonials.length,
              itemBuilder: (context, index) {
                return _TestimonialCard(testimonial: _testimonials[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _TestimonialCard extends StatelessWidget {
  final _Testimonial testimonial;

  const _TestimonialCard({required this.testimonial});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      margin: const EdgeInsets.only(right: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                for (int i = 0; i < testimonial.rating; i++)
                  const Icon(Icons.star, color: Colors.amber, size: 20),
                const Spacer(),
                CircleAvatar(
                  backgroundImage: NetworkImage(testimonial.avatarUrl),
                ),
              ],
            ),
            const SizedBox(height: 15),
            Text(
              testimonial.comment,
              style: const TextStyle(fontStyle: FontStyle.italic, height: 1.5),
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 15),
            Text(
              testimonial.customerName,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              testimonial.date,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}

class _Testimonial {
  final String customerName;
  final String comment;
  final String avatarUrl;
  final int rating;
  final String date;

  const _Testimonial({
    required this.customerName,
    required this.comment,
    required this.avatarUrl,
    required this.rating,
    required this.date,
  });
}

const List<_Testimonial> _testimonials = [
  _Testimonial(
    customerName: 'Josiah Me',
    comment: 'The best pizza in town! The crust is perfectly crispy.',
    avatarUrl: 'https://randomuser.me/api/portraits/men/75.jpg',
    rating: 5,
    date: 'March 15, 2025',
  ),
  _Testimonial(
    customerName: 'Michael Oyunga',
    comment: 'My family\'s favorite. Delivery is always on time!',
    avatarUrl: 'https://randomuser.me/api/portraits/women/65.jpg',
    rating: 4,
    date: 'February 28, 2025',
  ),
  _Testimonial(
    customerName: 'Emma Mapesa',
    comment: 'Love their gluten-free options! Very careful with preparation.',
    avatarUrl: 'https://randomuser.me/api/portraits/men/83.jpg',
    rating: 5,
    date: 'April 2, 2025',
  ),
];
