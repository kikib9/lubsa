import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../data/clothing_data.dart';
import '../../models/clothing_item.dart';

class OutfitStudioScreen extends StatefulWidget {
  const OutfitStudioScreen({super.key});

  @override
  State<OutfitStudioScreen> createState() => _OutfitStudioScreenState();
}

class _OutfitStudioScreenState extends State<OutfitStudioScreen> {
  final Set<String> selectedItems = {};

  bool get isDark => Theme.of(context).brightness == Brightness.dark;

  Color get textColor => Theme.of(context).colorScheme.onSurface;

  Color get surfaceColor => Theme.of(context).colorScheme.surface;

  Color get primaryColor => Theme.of(context).colorScheme.primary;

  Color get secondaryTextColor =>
      isDark ? AppColors.dustyMauve : AppColors.deepMauve;

  Color get iconBackgroundColor =>
      isDark ? const Color(0xFF493B4D) : AppColors.mauveMist;

  List<ClothingItem> get selectedClothes {
    return ClothingData.items
        .where((item) => selectedItems.contains(item.id))
        .toList();
  }

  IconData _categoryIcon(String category) {
    switch (category) {
      case 'Dresses':
        return Icons.checkroom_rounded;
      case 'Tops':
        return Icons.dry_cleaning_outlined;
      case 'Pants':
        return Icons.straighten_rounded;
      case 'Bags':
      case 'Shoes':
        return Icons.shopping_bag_outlined;
      case 'Accessories':
        return Icons.watch_outlined;
      default:
        return Icons.checkroom_rounded;
    }
  }

  Widget _buildClothingImage(
    ClothingItem item, {
    double size = 75,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Image.asset(
        item.image,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: size,
            height: size,
            color: iconBackgroundColor,
            child: Icon(
              _categoryIcon(item.category),
              size: 35,
              color: primaryColor,
            ),
          );
        },
      ),
    );
  }

  void _toggleSelection(ClothingItem item) {
    setState(() {
      if (selectedItems.contains(item.id)) {
        selectedItems.remove(item.id);
      } else {
        selectedItems.add(item.id);
      }
    });
  }

  void _createOutfit() {
    if (selectedItems.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please select at least one item.'),
          backgroundColor: primaryColor,
        ),
      );
      return;
    }

    Navigator.pop(context, selectedClothes);
  }

  @override
  Widget build(BuildContext context) {
    final clothes = ClothingData.items;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        title: Text(
          'OUTFIT STUDIO',
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        centerTitle: true,
      ),
      body: clothes.isEmpty
          ? Center(
              child: Text(
                'Your wardrobe is empty.',
                style: TextStyle(
                  color: secondaryTextColor,
                  fontSize: 16,
                ),
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: isDark
                            ? const [
                                Color(0xFF493B4D),
                                Color(0xFF302832),
                              ]
                            : const [
                                AppColors.deepMauve,
                                AppColors.dustyMauve,
                              ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.auto_awesome,
                          color: AppColors.champagneGold,
                          size: 30,
                        ),
                        const SizedBox(height: 15),
                        const Text(
                          'Create Your Signature Look',
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Mix your favorite pieces and create an outfit that reflects your style.',
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 13,
                            height: 1.6,
                          ),
                        ),
                        const SizedBox(height: 18),
                        Row(
                          children: [
                            const Icon(
                              Icons.checkroom,
                              color: AppColors.champagneGold,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${selectedItems.length} ITEMS SELECTED',
                              style: const TextStyle(
                                color: AppColors.white,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  Text(
                    'Your Outfit Preview',
                    style: TextStyle(
                      color: textColor,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    width: double.infinity,
                    constraints: const BoxConstraints(minHeight: 155),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: surfaceColor,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(
                        color: isDark
                            ? const Color(0xFF493B4D)
                            : AppColors.warmNude,
                      ),
                    ),
                    child: selectedClothes.isEmpty
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.style_outlined,
                                size: 42,
                                color: secondaryTextColor,
                              ),
                              const SizedBox(height: 10),
                              Text(
                                'Your outfit will appear here',
                                style: TextStyle(
                                  color: secondaryTextColor,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                'Select pieces from your wardrobe below.',
                                style: TextStyle(
                                  color: AppColors.dustyMauve,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          )
                        : Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: selectedClothes.map((item) {
                              return Container(
                                width: 105,
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: iconBackgroundColor,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Column(
                                  children: [
                                    _buildClothingImage(
                                      item,
                                      size: 82,
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      item.name,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: textColor,
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                  ),
                  const SizedBox(height: 28),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Choose Your Pieces',
                        style: TextStyle(
                          color: textColor,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '${clothes.length} ITEMS',
                        style: TextStyle(
                          color: secondaryTextColor,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tap on an item to add or remove it from your outfit.',
                    style: TextStyle(
                      color: secondaryTextColor,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 18),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: clothes.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 13,
                      mainAxisSpacing: 13,
                      childAspectRatio: 0.88,
                    ),
                    itemBuilder: (context, index) {
                      final item = clothes[index];
                      final isSelected = selectedItems.contains(item.id);

                      return GestureDetector(
                        onTap: () => _toggleSelection(item),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.all(13),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? (isDark
                                    ? const Color(0xFF493B4D)
                                    : AppColors.warmNude)
                                : surfaceColor,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: isSelected
                                  ? primaryColor
                                  : (isDark
                                      ? const Color(0xFF493B4D)
                                      : AppColors.warmNude),
                              width: isSelected ? 2 : 1,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Stack(
                                children: [
                                  _buildClothingImage(
                                    item,
                                    size: 75,
                                  ),
                                  if (isSelected)
                                    Positioned(
                                      top: 4,
                                      right: 4,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: AppColors.white,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(
                                          Icons.check_circle,
                                          color: primaryColor,
                                          size: 22,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Text(
                                item.name,
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: textColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                item.category,
                                style: TextStyle(
                                  color: secondaryTextColor,
                                  fontSize: 11,
                                ),
                              ),
                              const SizedBox(height: 7),
                              Text(
                                isSelected ? 'SELECTED' : 'TAP TO SELECT',
                                style: TextStyle(
                                  color: isSelected
                                      ? primaryColor
                                      : secondaryTextColor,
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 25),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton.icon(
                      onPressed: _createOutfit,
                      icon: const Icon(Icons.auto_awesome),
                      label: const Text(
                        'CREATE OUTFIT',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            isDark ? const Color(0xFF493B4D) : primaryColor,
                        foregroundColor:
                            isDark ? AppColors.champagneGold : AppColors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
