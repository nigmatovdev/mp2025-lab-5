import 'package:flutter/material.dart';

/// A custom container widget demonstrating decoration, margin, padding, rounded corners and an icon child.
class CustomContainerWidget extends StatelessWidget {
  const CustomContainerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.all(20.0), // External spacing
        padding: const EdgeInsets.all(16.0), // Internal spacing
        height: 150,
        width: 150,
        decoration: BoxDecoration(
          color: Colors.teal,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              spreadRadius: 2,
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: const Icon(Icons.home_filled, color: Colors.white, size: 48),
      ),
    );
  }
}
