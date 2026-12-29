import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../data/category_catalog_data.dart';
import '../category_products_screen.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  final List<Map<String, dynamic>> categories = const [
    {
      'name': 'Dresses',
      'subtitle': 'Elegant dresses for every occasion',
      'icon': Icons.checkroom_rounded,
      'image': 'assets/images/category_dresses.png',
    },
    {
      'name': 'Tops',
      'subtitle': 'Blouses, shirts and more',
      'icon': Icons.dry_cleaning_outlined,
      'image': 'assets/images/category_tops.png',
    },
    {
      'name': 'Pants',
      'subtitle': 'Trousers and everyday essentials',
      'icon': Icons.accessibility_new_rounded,
      'image': 'assets/images/category_pants.png',
    },
    {
      'name': 'Shoes',
      'subtitle': 'Complete your look',
      'icon': Icons.snowshoeing,
      'image': 'assets/images/category_shoes.png',
    },
    {
      'name': 'Bags',
      'subtitle': 'Your favorite accessories',
      'icon': Icons.shopping_bag_outlined,
      'image': 'assets/images/category_bags.png',
    },
    {
      'name': 'Accessories',
      'subtitle': 'The little details that matter',
      'icon': Icons.diamond_outlined,
      'image': 'assets/images/category_accessories.png',
    },
  ];

  Widget _buildCategoryImage(
    Map<String, dynamic> category,
    bool isDark,
  ) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: Image.asset(
        category['image'] as String,
        width: double.infinity,
        height: 105,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: double.infinity,
            height: 105,
            color: isDark ? const Color(0xFF493B4D) : AppColors.warmNude,
            child: Icon(
              category['icon'] as IconData,
              size: 38,
              color: isDark ? AppColors.dustyMauve : AppColors.deepMauve,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final textColor = Theme.of(context).colorScheme.onSurface;
    final cardColor = Theme.of(context).colorScheme.surface;

    final secondaryColor = isDark ? AppColors.dustyMauve : AppColors.deepMauve;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        iconTheme: IconThemeData(color: textColor),
        title: Text(
          'Categories',
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22, 15, 22, 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Find Your Style',
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Explore our collection, one category at a time.',
              style: TextStyle(
                fontSize: 13,
                color: secondaryColor,
              ),
            ),
            const SizedBox(height: 25),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: categories.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 0.72,
              ),
              itemBuilder: (context, index) {
                final category = categories[index];

                final count = CategoryCatalogData.products
                    .where(
                      (item) => item.category == category['name'],
                    )
                    .length;

                return InkWell(
                  borderRadius: BorderRadius.circular(22),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CategoryProductsScreen(
                          categoryName: category['name'] as String,
                        ),
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(
                        color: isDark
                            ? const Color(0xFF493B4D)
                            : AppColors.warmNude,
                        width: isDark ? 1 : 0,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildCategoryImage(category, isDark),
                        const SizedBox(height: 11),
                        Text(
                          category['name'] as String,
                          style: TextStyle(
                            color: textColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          category['subtitle'] as String,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: secondaryColor,
                            fontSize: 10,
                            height: 1.4,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          '$count items',
                          style: const TextStyle(
                            color: AppColors.champagneGold,
                            fontWeight: FontWeight.bold,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
