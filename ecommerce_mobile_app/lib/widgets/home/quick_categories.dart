import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_dimensions.dart';

class QuickCategories extends StatelessWidget {
  const QuickCategories({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {
        'name': 'Electronics',
        'iconUrl': 'https://img.icons8.com/fluency/48/laptop.png',
        'color': AppColors.categoryElectronics,
      },
      {
        'name': 'Fashion',
        'iconUrl': 'https://img.icons8.com/fluency/48/clothes.png',
        'color': AppColors.categoryFashion,
      },
      {
        'name': 'Home & Living',
        'iconUrl': 'https://img.icons8.com/fluency/48/home.png',
        'color': AppColors.categoryHome,
      },
      {
        'name': 'Sports',
        'iconUrl': 'https://img.icons8.com/fluency/48/basketball.png',
        'color': AppColors.categorySports,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium),
          child: Text(
            '🛍️ Shop by Category',
            style: TextStyle(
              fontSize: AppDimensions.fontSizeTitle,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        const SizedBox(height: AppDimensions.paddingMedium),
        SizedBox(
          height: 110, // Increased height for better visual impact
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category = categories[index];
              return GestureDetector(
                onTap: () {
                  // Add category navigation logic here
                },
                child: Container(
                  width: 90, // Increased width
                  margin: const EdgeInsets.only(right: AppDimensions.categoryItemSpacing),
                  child: Column(
                    children: [
                      // Clean category icon container
                      Container(
                        width: 70,
                        height: 70,
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: (category['color'] as Color).withValues(alpha: 0.2),
                            width: 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.shadowBlue,
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Image.network(
                            category['iconUrl'] as String,
                            width: 40,
                            height: 40,
                            errorBuilder: (context, error, stackTrace) {
                              // Fallback to Material Icon if network image fails
                              return Icon(
                                Icons.category,
                                size: 32,
                                color: category['color'] as Color,
                              );
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        category['name'] as String,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
