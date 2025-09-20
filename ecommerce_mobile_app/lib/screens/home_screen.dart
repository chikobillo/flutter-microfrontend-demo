import 'package:flutter/material.dart';
import '../widgets/home/hero_banner.dart';
import '../widgets/home/quick_categories.dart';
import '../widgets/home/featured_products.dart';
import '../constants/app_dimensions.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 100.0), // Add bottom padding for navigation
      child: const Column(
        children: [
          // Hero Banner
          HeroBanner(),

          // Quick Categories
          QuickCategories(),

          // Featured Products
          FeaturedProducts(),
        ],
      ),
    );
  }
}