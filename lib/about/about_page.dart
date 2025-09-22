import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class WhyWorkWithUsPage extends StatelessWidget {
  const WhyWorkWithUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> items = [
      {
        'title': 'Our Passion',
        'description':
        'We are passionate about turning ideas into powerful digital solutions. Every project is fueled by creativity, innovation, and a drive for excellence.',
        'icon': FontAwesomeIcons.userTie,
      },
      {
        'title': 'Trustworthiness',
        'description':
        'We believe in building long-term partnerships based on honesty and transparency.You can count on us to deliver what we promise, every time.',
        'icon': FontAwesomeIcons.handshake,
      },
      {
        'title': 'Quality',
        'description':
     " Our focus is on delivering flawless, user-friendly, and scalable products.We follow best practices and rigorous testing to ensure top-notch results.",

      'icon': FontAwesomeIcons.clipboardCheck,
      },
      {
        'title': 'Reputation',
        'description':
        'Our work speaks for itself through satisfied clients and successful projects.We take pride in being recognized as a reliable tech partner.',
        'icon': FontAwesomeIcons.star,
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 75),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 30),
          const Text(
            'Why work with Scout Infotech ?',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 26,
            ),
          ),
          const SizedBox(height: 60),
          Row(
            children: items.map((item) {
              return _buildCard(
                item['title']!,
                item['description']!,
                item['icon'],
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(String title, String description, IconData? icon) {
    return Expanded(
      child: Container(
        height: 220,
        margin: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(6),
          border: const Border(
            bottom: BorderSide(color: Color(0xff00639A), width: 3),
          ),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                if (icon != null) FaIcon(icon, size: 30),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              description,
              textAlign: TextAlign.justify,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[800],
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
