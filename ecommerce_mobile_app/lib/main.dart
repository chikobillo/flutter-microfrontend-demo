import 'package:flutter/material.dart';
import 'package:forui/forui.dart';
import 'models/nav_item.dart';
import 'screens/home_screen.dart';
import 'screens/categories_screen.dart';
import 'screens/protection_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/profile_screen.dart';
import 'widgets/common/bottom_navigation_widget.dart';
import 'constants/app_colors.dart';

void main() {
  runApp(const EcommerceApp());
}

class EcommerceApp extends StatelessWidget {
  const EcommerceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ecommerce Shop',
      builder: (context, child) => FTheme(
        data: FThemes.zinc.light,
        child: child!,
      ),
      home: const MainScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  Widget? _protectionDetailWidget;

  final List<NavItem> _navItems = [
    NavItem(icon: Icons.home, label: 'Home'),
    NavItem(icon: Icons.category, label: 'Categories'),
    NavItem(icon: Icons.shield, label: 'Protection'),
    NavItem(icon: Icons.shopping_cart, label: 'Cart'),
    NavItem(icon: Icons.person, label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 1,
        shadowColor: AppColors.shadow,
        title: Row(
          children: [
            Icon(
              Icons.store,
              size: 24,
              color: AppColors.primary,
            ),
            const SizedBox(width: 8),
            const Text(
              'Shop & Protect',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
        actions: [
          if (_selectedIndex == 2 && _protectionDetailWidget != null)
            IconButton(
              onPressed: () {
                setState(() {
                  _protectionDetailWidget = null;
                });
              },
              icon: const Icon(Icons.arrow_back, color: AppColors.textSecondary),
            ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, color: AppColors.textSecondary),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_outlined, color: AppColors.textSecondary),
          ),
        ],
      ),
      body: _buildContent(),
      bottomNavigationBar: BottomNavigationWidget(
        navItems: _navItems,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
            // Clear protection detail when navigating away from protection tab
            if (index != 2) {
              _protectionDetailWidget = null;
            }
          });
        },
      ),
    );
  }

  Widget _buildContent() {
    switch (_selectedIndex) {
      case 0:
        return const HomeScreen();
      case 1:
        return const CategoriesScreen();
      case 2:
        return ProtectionScreen(
          protectionDetailWidget: _protectionDetailWidget,
          onNavigateToDetail: (widget) {
            setState(() {
              _protectionDetailWidget = widget;
            });
          },
        );
      case 3:
        return const CartScreen();
      case 4:
        return const ProfileScreen();
      default:
        return const HomeScreen();
    }
  }
}