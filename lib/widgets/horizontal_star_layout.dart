import 'package:flutter/material.dart';

/// Horizontal layout with evenly distributed star icons using MainAxisAlignment.spaceEvenly.
class HorizontalStarLayout extends StatelessWidget {
  const HorizontalStarLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: const [
          Icon(Icons.star, size: 45, color: Colors.amber),
          Icon(Icons.star, size: 45, color: Colors.amber),
          Icon(Icons.star, size: 45, color: Colors.amber),
          Icon(Icons.star, size: 45, color: Colors.amber),
          Icon(Icons.star, size: 45, color: Colors.amber),
        ],
      ),
    );
  }
}
