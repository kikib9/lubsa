import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../models/clothing_item.dart';
import '../../models/outfit.dart';
import '../../data/outfit_data.dart';

class OutfitDetailsScreen extends StatefulWidget {
  final List<ClothingItem> items;

  const OutfitDetailsScreen({
    super.key,
    required this.items,
  });

  @override
  State<OutfitDetailsScreen> createState() => _OutfitDetailsScreenState();
}

class _OutfitDetailsScreenState extends State<OutfitDetailsScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController occasionController = TextEditingController();

  bool isSaved = false;

  bool get isDark => Theme.of(context).brightness == Brightness.dark;

  Color get textColor => isDark ? AppColors.white : AppColors.darkPlum;

  Color get secondaryColor =>
      isDark ? const Color(0xFFC5A3B9) : AppColors.deepMauve;

  Color get surfaceColor => isDark ? const Color(0xFF302832) : AppColors.white;

  Color get borderColor =>
      isDark ? const Color(0xFF594B5A) : AppColors.warmNude;

  Color get accentColor =>
      isDark ? const Color(0xFF493B4D) : AppColors.deepMauve;

  @override
  void dispose() {
    nameController.dispose();
    occasionController.dispose();
    super.dispose();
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
        return Icons.shopping_bag_outlined;
      case 'Shoes':
        return Icons.shopping_bag_outlined;
      case 'Accessories':
        return Icons.watch_outlined;
      default:
        return Icons.checkroom_rounded;
    }
  }

  void _saveOutfit() {
    if (nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please enter an outfit name.'),
          backgroundColor: accentColor,
        ),
      );
      return;
    }

    final newOutfit = Outfit(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: nameController.text.trim(),
      occasion: occasionController.text.trim().isEmpty
          ? 'Not specified'
          : occasionController.text.trim(),
      items: List<ClothingItem>.from(widget.items),
    );

    OutfitData.savedOutfits.add(newOutfit);

    setState(() {
      isSaved = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Outfit saved successfully!'),
        backgroundColor: accentColor,
      ),
    );
  }

  Widget _buildDetail(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              color: secondaryColor,
              fontSize: 13,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: textColor,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(
        color: secondaryColor.withOpacity(0.7),
      ),
      filled: true,
      fillColor: surfaceColor,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 15,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(
          color: secondaryColor,
          width: 1.5,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        foregroundColor: textColor,
        title: Text(
          'OUTFIT DETAILS',
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.4,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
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
                          const Color(0xFF72566F),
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
                    'Your Style, Your Story',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'A beautiful combination created by you.',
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
              'Selected Pieces',
              style: TextStyle(
                color: textColor,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            ...widget.items.map((item) {
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: surfaceColor,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: borderColor),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 65,
                      height: 65,
                      decoration: BoxDecoration(
                        color: isDark
                            ? const Color(0xFF493B4D)
                            : AppColors.warmNude,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Icon(
                        _categoryIcon(item.category),
                        color: isDark
                            ? AppColors.champagneGold
                            : AppColors.deepMauve,
                        size: 32,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.name,
                            style: TextStyle(
                              color: textColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            '${item.category} • ${item.color}',
                            style: TextStyle(
                              color: secondaryColor,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.check_circle,
                      color: secondaryColor,
                    ),
                  ],
                ),
              );
            }),
            const SizedBox(height: 20),
            Text(
              'Outfit Information',
              style: TextStyle(
                color: textColor,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: surfaceColor,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: borderColor),
              ),
              child: Column(
                children: [
                  _buildDetail(
                    'Total Pieces',
                    '${widget.items.length} Items',
                  ),
                  _buildDetail(
                    'Categories',
                    '${widget.items.map((item) => item.category).toSet().length} Types',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            Text(
              'Name Your Outfit',
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: nameController,
              style: TextStyle(color: textColor),
              cursorColor: secondaryColor,
              decoration: _inputDecoration(
                'e.g. Elegant Everyday Look',
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Occasion',
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: occasionController,
              style: TextStyle(color: textColor),
              cursorColor: secondaryColor,
              decoration: _inputDecoration(
                'e.g. University, Work, Party',
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: isSaved ? null : _saveOutfit,
                icon: Icon(
                  isSaved ? Icons.check_circle : Icons.bookmark_outline,
                ),
                label: Text(
                  isSaved ? 'OUTFIT SAVED' : 'SAVE OUTFIT',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: accentColor,
                  foregroundColor:
                      isDark ? AppColors.champagneGold : AppColors.white,
                  disabledBackgroundColor:
                      isDark ? const Color(0xFF594B5A) : AppColors.dustyMauve,
                  disabledForegroundColor: AppColors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
