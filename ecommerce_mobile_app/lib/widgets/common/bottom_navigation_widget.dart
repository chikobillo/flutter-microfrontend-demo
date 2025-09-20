import 'package:flutter/material.dart';
import '../../models/nav_item.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_dimensions.dart';

class BottomNavigationWidget extends StatelessWidget {
  final List<NavItem> navItems;
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavigationWidget({
    super.key,
    required this.navItems,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      backgroundColor: AppColors.surface,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.textSecondary,
      selectedFontSize: AppDimensions.fontSizeSmall,
      unselectedFontSize: AppDimensions.fontSizeSmall,
      currentIndex: currentIndex,
      onTap: onTap,
      items: navItems.map((item) => BottomNavigationBarItem(
        icon: Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Icon(item.icon, size: AppDimensions.iconSizeSmall),
        ),
        label: item.label,
      )).toList(),
    );
  }
}