import 'package:flutter/material.dart';

/// Vertical layout with left-aligned star icons using CrossAxisAlignment.start.
class VerticalStarLayout extends StatelessWidget {
  const VerticalStarLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Icon(Icons.star, size: 45, color: Colors.deepOrange),
          Icon(Icons.star, size: 45, color: Colors.deepOrange),
          Icon(Icons.star, size: 45, color: Colors.deepOrange),
          Icon(Icons.star, size: 45, color: Colors.deepOrange),
          Icon(Icons.star, size: 45, color: Colors.deepOrange),
        ],
      ),
    );
  }
}
