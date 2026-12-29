import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../models/clothing_item.dart';
import 'edit_item_screen.dart';

class ItemDetailsScreen extends StatefulWidget {
  final ClothingItem item;

  const ItemDetailsScreen({
    super.key,
    required this.item,
  });

  @override
  State<ItemDetailsScreen> createState() => _ItemDetailsScreenState();
}

class _ItemDetailsScreenState extends State<ItemDetailsScreen> {
  bool get isDark => Theme.of(context).brightness == Brightness.dark;

  Color get textColor => Theme.of(context).colorScheme.onSurface;

  Color get secondaryColor =>
      isDark ? AppColors.dustyMauve : AppColors.deepMauve;

  Color get cardColor => Theme.of(context).colorScheme.surface;

  Color get iconBackground =>
      isDark ? const Color(0xFF493B4D) : AppColors.warmNude;

  Future<void> _openEditScreen() async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => EditItemScreen(item: widget.item),
      ),
    );

    if (result == true && mounted) {
      setState(() {});
    }
  }

  Widget _buildItemImage(ClothingItem item) {
    return Image.asset(
      item.image,
      width: double.infinity,
      height: double.infinity,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        return Center(
          child: Icon(
            _categoryIcon(item.category),
            size: 100,
            color: secondaryColor,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        iconTheme: IconThemeData(color: textColor),
        title: Text(
          'Item Details',
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                item.isFavorite = !item.isFavorite;
              });
            },
            icon: Icon(
              item.isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isDark ? AppColors.dustyMauve : AppColors.deepMauve,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 280,
              decoration: BoxDecoration(
                color: iconBackground,
                borderRadius: BorderRadius.circular(28),
              ),
              clipBehavior: Clip.antiAlias,
              child: _buildItemImage(item),
            ),
            const SizedBox(height: 25),
            Text(
              item.name,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              item.category,
              style: TextStyle(
                fontSize: 15,
                color: secondaryColor,
              ),
            ),
            const SizedBox(height: 25),
            _detailRow('Color', item.color),
            _detailRow('Season', item.season),
            _detailRow('Category', item.category),
            const SizedBox(height: 25),
            Text(
              'Description',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              item.description.isEmpty
                  ? 'No description available.'
                  : item.description,
              style: TextStyle(
                fontSize: 14,
                height: 1.7,
                color: secondaryColor,
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton.icon(
                onPressed: _openEditScreen,
                icon: const Icon(Icons.edit_outlined),
                label: const Text(
                  'EDIT ITEM',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      isDark ? const Color(0xFF493B4D) : AppColors.deepMauve,
                  foregroundColor:
                      isDark ? AppColors.champagneGold : AppColors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              height: 54,
              child: OutlinedButton.icon(
                onPressed: () {
                  setState(() {
                    item.isFavorite = !item.isFavorite;
                  });
                },
                icon: Icon(
                  item.isFavorite ? Icons.favorite : Icons.favorite_border,
                ),
                label: Text(
                  item.isFavorite
                      ? 'Remove from Favorites'
                      : 'Add to Favorites',
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor:
                      isDark ? AppColors.dustyMauve : AppColors.deepMauve,
                  side: BorderSide(
                    color: isDark ? AppColors.dustyMauve : AppColors.deepMauve,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              color: secondaryColor,
              fontSize: 14,
            ),
          ),
          Flexible(
            child: Text(
              value.isEmpty ? 'Not specified' : value,
              textAlign: TextAlign.end,
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  IconData _categoryIcon(String category) {
    switch (category) {
      case 'Dresses':
        return Icons.checkroom_rounded;
      case 'Bags':
        return Icons.shopping_bag_outlined;
      case 'Shoes':
        return Icons.snowshoeing;
      case 'Tops':
        return Icons.dry_cleaning_outlined;
      case 'Pants':
        return Icons.straighten_rounded;
      case 'Accessories':
        return Icons.diamond_outlined;
      default:
        return Icons.checkroom_rounded;
    }
  }
}
