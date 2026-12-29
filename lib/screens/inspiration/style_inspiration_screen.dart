import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class StyleInspirationScreen extends StatefulWidget {
  const StyleInspirationScreen({super.key});

  @override
  State<StyleInspirationScreen> createState() => _StyleInspirationScreenState();
}

class _StyleInspirationScreenState extends State<StyleInspirationScreen> {
  String selectedCategory = 'All';

  final List<Map<String, dynamic>> inspirations = [
    {
      'name': 'Elegant Everyday',
      'category': 'Casual',
      'description': 'A simple and elegant look for everyday moments.',
      'pieces': 'White Shirt • Beige Pants • Handbag',
      'image': 'assets/images/elegant_everyday.png',
      'icon': Icons.checkroom_rounded,
      'color': AppColors.warmNude,
    },
    {
      'name': 'Office Chic',
      'category': 'Work',
      'description': 'A polished outfit for a confident workday.',
      'pieces': 'Blazer • Tailored Pants • Heels',
      'image': 'assets/images/office_chic.png',
      'icon': Icons.business_center_rounded,
      'color': AppColors.dustyMauve,
    },
    {
      'name': 'Soft Elegance',
      'category': 'Party',
      'description': 'A graceful style for special occasions.',
      'pieces': 'Elegant Dress • Heels • Accessories',
      'image': 'assets/images/soft_elegance.png',
      'icon': Icons.auto_awesome_rounded,
      'color': AppColors.champagneGold,
    },
    {
      'name': 'University Look',
      'category': 'Casual',
      'description': 'Comfortable pieces with a modern touch.',
      'pieces': 'Basic Top • Jeans • Sneakers',
      'image': 'assets/images/university_look.png',
      'icon': Icons.school_rounded,
      'color': AppColors.mauveMist,
    },
    {
      'name': 'Classic Evening',
      'category': 'Party',
      'description': 'A timeless combination for evening events.',
      'pieces': 'Black Dress • Clutch • Heels',
      'image': 'assets/images/classic_evening.png',
      'icon': Icons.nightlife_rounded,
      'color': AppColors.deepMauve,
    },
    {
      'name': 'Smart Workwear',
      'category': 'Work',
      'description': 'A refined look that keeps you comfortable.',
      'pieces': 'Shirt • Wide-leg Pants • Loafers',
      'image': 'assets/images/smart_workwear.png',
      'icon': Icons.work_outline_rounded,
      'color': AppColors.warmNude,
    },
  ];

  List<Map<String, dynamic>> get filteredInspirations {
    if (selectedCategory == 'All') {
      return inspirations;
    }

    return inspirations
        .where((item) => item['category'] == selectedCategory)
        .toList();
  }

  Widget buildInspirationImage(
    Map<String, dynamic> item, {
    double? height,
  }) {
    return Image.asset(
      item['image'],
      width: double.infinity,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: double.infinity,
          height: height,
          color: item['color'],
          child: Icon(
            item['icon'],
            size: 55,
            color: AppColors.deepMauve,
          ),
        );
      },
    );
  }

  void showInspirationDetails(
    Map<String, dynamic> item,
    bool isDark,
  ) {
    final backgroundColor =
        isDark ? const Color(0xFF302832) : AppColors.mauveMist;

    final cardColor = isDark ? const Color(0xFF493B4D) : AppColors.white;

    final textColor = isDark ? AppColors.white : AppColors.darkPlum;

    final secondaryColor =
        isDark ? AppColors.champagneGold : AppColors.deepMauve;

    showModalBottomSheet(
      context: context,
      backgroundColor: backgroundColor,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(28),
        ),
      ),
      builder: (context) {
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 45,
                    height: 5,
                    decoration: BoxDecoration(
                      color: AppColors.dustyMauve,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: buildInspirationImage(
                    item,
                    height: 230,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  item['name'],
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  item['description'],
                  style: TextStyle(
                    fontSize: 14,
                    color: secondaryColor,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 22),
                Text(
                  'Style Combination',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    item['pieces'],
                    style: TextStyle(
                      color: secondaryColor,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isDark
                          ? const Color(0xFF6B536F)
                          : AppColors.deepMauve,
                      foregroundColor: AppColors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: const Text('CLOSE'),
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget buildCategory(String category, bool isDark) {
    final isSelected = selectedCategory == category;

    final cardColor = isDark ? const Color(0xFF493B4D) : AppColors.white;

    final selectedColor =
        isDark ? const Color(0xFF96758E) : AppColors.deepMauve;

    final textColor = isDark ? AppColors.champagneGold : AppColors.deepMauve;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = category;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 11,
        ),
        decoration: BoxDecoration(
          color: isSelected ? selectedColor : cardColor,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Text(
          category,
          style: TextStyle(
            color: isSelected ? AppColors.white : textColor,
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final items = filteredInspirations;

    final backgroundColor =
        isDark ? const Color(0xFF302832) : AppColors.mauveMist;

    final cardColor = isDark ? const Color(0xFF493B4D) : AppColors.white;

    final textColor = isDark ? AppColors.white : AppColors.darkPlum;

    final secondaryColor =
        isDark ? AppColors.champagneGold : AppColors.deepMauve;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: textColor),
        title: Text(
          'STYLE INSPIRATION',
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.3,
            fontSize: 16,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 22,
                vertical: 15,
              ),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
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
                  borderRadius: BorderRadius.circular(25),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.auto_awesome,
                      color: AppColors.champagneGold,
                      size: 32,
                    ),
                    SizedBox(height: 15),
                    Text(
                      'Find Your Style',
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Discover new looks and get inspired every day.',
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 13,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 20, 22, 15),
              child: Text(
                'Explore Styles',
                style: TextStyle(
                  color: textColor,
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(
              height: 45,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                ),
                children: [
                  buildCategory('All', isDark),
                  buildCategory('Casual', isDark),
                  buildCategory('Work', isDark),
                  buildCategory('Party', isDark),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 25, 22, 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Inspired Looks',
                    style: TextStyle(
                      color: textColor,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '${items.length} Looks',
                    style: TextStyle(
                      color: secondaryColor,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: items.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 13,
                  mainAxisSpacing: 15,
                  childAspectRatio: 0.78,
                ),
                itemBuilder: (context, index) {
                  final item = items[index];

                  return GestureDetector(
                    onTap: () => showInspirationDetails(item, isDark),
                    child: Container(
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: buildInspirationImage(item),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['name'],
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: textColor,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  item['category'],
                                  style: TextStyle(
                                    color: secondaryColor,
                                    fontSize: 12,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Text(
                                      'VIEW LOOK',
                                      style: TextStyle(
                                        color: secondaryColor,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 0.6,
                                      ),
                                    ),
                                    const SizedBox(width: 5),
                                    Icon(
                                      Icons.arrow_forward_rounded,
                                      size: 13,
                                      color: secondaryColor,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
