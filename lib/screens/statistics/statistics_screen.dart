import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../data/clothing_data.dart';
import '../../data/outfit_data.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final backgroundColor =
        isDark ? const Color(0xFF302832) : AppColors.mauveMist;

    final cardColor = isDark ? const Color(0xFF493B4D) : AppColors.white;

    final textColor = isDark ? AppColors.white : AppColors.darkPlum;

    final secondaryColor =
        isDark ? AppColors.champagneGold : AppColors.deepMauve;

    final items = ClothingData.items;
    final outfits = OutfitData.savedOutfits;

    final Map<String, int> categoryCounts = {};

    for (final item in items) {
      categoryCounts[item.category] = (categoryCounts[item.category] ?? 0) + 1;
    }

    final categories = categoryCounts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    final maxCount = categories.isEmpty ? 1 : categories.first.value;

    final uniqueColors = items.map((item) => item.color).toSet().length;

    final mostUsedCategory = categories.isEmpty ? 'None' : categories.first.key;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: textColor),
        title: Text(
          'MY STATISTICS',
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.4,
            fontSize: 16,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(23),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isDark
                      ? [
                          const Color(0xFF493B4D),
                          const Color(0xFF6B536F),
                        ]
                      : [
                          AppColors.deepMauve,
                          AppColors.dustyMauve,
                        ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.analytics_rounded,
                    color: AppColors.champagneGold,
                    size: 35,
                  ),
                  SizedBox(height: 15),
                  Text(
                    'Your Wardrobe Overview',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Discover your wardrobe at a glance.',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            Text(
              'At A Glance',
              style: TextStyle(
                color: textColor,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    icon: Icons.checkroom_rounded,
                    title: 'Clothing Items',
                    value: '${items.length}',
                    subtitle: 'Total pieces',
                    isDark: isDark,
                  ),
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: _buildStatCard(
                    icon: Icons.bookmark_rounded,
                    title: 'Saved Outfits',
                    value: '${outfits.length}',
                    subtitle: 'Your looks',
                    isDark: isDark,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 13),
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    icon: Icons.category_rounded,
                    title: 'Categories',
                    value: '${categories.length}',
                    subtitle: 'Different types',
                    isDark: isDark,
                  ),
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: _buildStatCard(
                    icon: Icons.palette_rounded,
                    title: 'Colors',
                    value: '$uniqueColors',
                    subtitle: 'Unique colors',
                    isDark: isDark,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            Text(
              'Category Breakdown',
              style: TextStyle(
                color: textColor,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'See how your clothing is distributed.',
              style: TextStyle(
                color: secondaryColor,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(22),
              ),
              child: categories.isEmpty
                  ? Text(
                      'No clothing data available yet.',
                      style: TextStyle(
                        color: secondaryColor,
                      ),
                    )
                  : Column(
                      children: categories.map((entry) {
                        final percentage = entry.value / maxCount;

                        return Padding(
                          padding: const EdgeInsets.only(
                            bottom: 20,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    entry.key,
                                    style: TextStyle(
                                      color: textColor,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Text(
                                    '${entry.value} items',
                                    style: TextStyle(
                                      color: secondaryColor,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(20),
                                child: LinearProgressIndicator(
                                  value: percentage,
                                  minHeight: 10,
                                  backgroundColor: isDark
                                      ? const Color(0xFF65566A)
                                      : AppColors.mauveMist,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    isDark
                                        ? AppColors.champagneGold
                                        : AppColors.deepMauve,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
            ),
            const SizedBox(height: 25),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF493B4D) : AppColors.warmNude,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.auto_awesome,
                    color:
                        isDark ? AppColors.champagneGold : AppColors.deepMauve,
                    size: 35,
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Your Favorite Category',
                          style: TextStyle(
                            color: secondaryColor,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          mostUsedCategory,
                          style: TextStyle(
                            color: textColor,
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            Center(
              child: Text(
                'LÜBSA • Your Style, Organized.',
                style: TextStyle(
                  color: secondaryColor,
                  fontSize: 12,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String title,
    required String value,
    required String subtitle,
    required bool isDark,
  }) {
    final cardColor = isDark ? const Color(0xFF493B4D) : AppColors.white;

    final textColor = isDark ? AppColors.white : AppColors.darkPlum;

    final secondaryColor =
        isDark ? AppColors.champagneGold : AppColors.deepMauve;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: secondaryColor,
            size: 27,
          ),
          const SizedBox(height: 15),
          Text(
            value,
            style: TextStyle(
              color: textColor,
              fontSize: 27,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            title,
            style: TextStyle(
              color: textColor,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(
              color: secondaryColor,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}
