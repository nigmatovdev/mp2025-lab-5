import 'package:flutter/material.dart';

import 'widgets/custom_container_widget.dart';
import 'widgets/horizontal_star_layout.dart';
import 'widgets/vertical_star_layout.dart';
import 'widgets/secure_input_field.dart';
import 'widgets/responsive_flex_layout.dart';
import 'widgets/spacing_demo_widget.dart';
import 'widgets/profile_info_card.dart';
import 'widgets/shopping_item_widget.dart';

void main() => runApp(const FlutterLabApp());

class FlutterLabApp extends StatelessWidget {
  const FlutterLabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Widget Laboratory',
      theme: ThemeData(primarySwatch: Colors.indigo, useMaterial3: true),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Flutter Widget Laboratory'),
          backgroundColor: Colors.indigo.shade600,
          foregroundColor: Colors.white,
        ),
        body: ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: const [
            CustomSectionTitle('Custom Container Widget'),
            SizedBox(height: 8),
            CustomContainerWidget(),

            CustomSectionTitle('Horizontal & Vertical Layouts'),
            HorizontalStarLayout(),
            SizedBox(height: 16),
            VerticalStarLayout(),

            CustomSectionTitle('Secure Text Input'),
            Padding(padding: EdgeInsets.all(16.0), child: SecureInputField()),

            CustomSectionTitle('Responsive Flex Layout'),
            SizedBox(height: 12),
            ResponsiveFlexLayout(),

            CustomSectionTitle('Spacing Demo'),
            SpacingDemoWidget(),

            CustomSectionTitle('User Profile Card'),
            ProfileInfoCard(),

            CustomSectionTitle('Shopping Item Display'),
            ShoppingItemWidget(),
          ],
        ),
      ),
    );
  }
}

class CustomSectionTitle extends StatelessWidget {
  final String text;
  const CustomSectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 4),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.indigo.shade800,
        ),
      ),
    );
  }
}
