import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../data/clothing_data.dart';
import '../../models/clothing_item.dart';
import 'categories_screen.dart';
import 'item_details_screen.dart';
import 'add_item_screen.dart';
import '../outfits/outfit_studio_screen.dart';
import '../outfits/outfit_details_screen.dart';

class WardrobeScreen extends StatefulWidget {
  const WardrobeScreen({super.key});

  @override
  State<WardrobeScreen> createState() => _WardrobeScreenState();
}

class _WardrobeScreenState extends State<WardrobeScreen> {
  String selectedCategory = 'All';
  String searchQuery = '';

  bool get isDark => Theme.of(context).brightness == Brightness.dark;
  Color get textColor => Theme.of(context).colorScheme.onSurface;
  Color get surfaceColor => Theme.of(context).colorScheme.surface;
  Color get primaryColor => Theme.of(context).colorScheme.primary;

  Color get secondaryTextColor =>
      isDark ? AppColors.dustyMauve : AppColors.deepMauve;

  Color get iconBackgroundColor =>
      isDark ? const Color(0xFF493B4D) : AppColors.warmNude;

  final List<String> categories = [
    'All',
    'Dresses',
    'Tops',
    'Pants',
    'Bags',
    'Shoes',
    'Accessories',
  ];

  List<ClothingItem> get filteredItems {
    return ClothingData.items.where((item) {
      final matchesCategory =
          selectedCategory == 'All' || item.category == selectedCategory;
      final matchesSearch =
          item.name.toLowerCase().contains(searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();
  }

  Future<void> _openCategories() async {
    final selected = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (context) => const CategoriesScreen()),
    );

    if (selected != null && mounted) {
      setState(() => selectedCategory = selected);
    }
  }

  void _openItemDetails(ClothingItem item) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ItemDetailsScreen(item: item),
      ),
    ).then((_) {
      if (mounted) setState(() {});
    });
  }

  Future<void> _openAddItem() async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (context) => const AddItemScreen()),
    );

    if (result == true && mounted) {
      setState(() {
        selectedCategory = 'All';
        searchQuery = '';
      });
    }
  }

  Future<void> _openOutfitStudio() async {
    final selectedItems = await Navigator.push<List<ClothingItem>>(
      context,
      MaterialPageRoute(builder: (context) => const OutfitStudioScreen()),
    );

    if (selectedItems != null && mounted) {
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => OutfitDetailsScreen(items: selectedItems),
        ),
      );
    }
  }

  Widget _itemImage(ClothingItem item) {
    return Image.asset(
      item.image,
      width: double.infinity,
      height: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Center(
          child: Icon(
            _getItemIcon(item.category),
            size: 65,
            color: primaryColor,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddItem,
        backgroundColor: primaryColor,
        foregroundColor: AppColors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text(
          'Add Item',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(22, 25, 22, 10),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'MY WARDROBE',
                              style: TextStyle(
                                fontSize: 11,
                                letterSpacing: 2.5,
                                color: secondaryTextColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 7),
                            Text(
                              'Your Collection',
                              style: TextStyle(
                                fontSize: 27,
                                fontWeight: FontWeight.bold,
                                color: textColor,
                              ),
                            ),
                          ],
                        ),
                        Material(
                          color: iconBackgroundColor,
                          borderRadius: BorderRadius.circular(16),
                          child: InkWell(
                            onTap: _openOutfitStudio,
                            borderRadius: BorderRadius.circular(16),
                            child: SizedBox(
                              width: 48,
                              height: 48,
                              child: Icon(
                                Icons.checkroom_rounded,
                                color: primaryColor,
                                size: 25,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: isDark
                            ? const Color(0xFF493B4D)
                            : AppColors.deepMauve,
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Row(
                        children: [
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'YOUR PERSONAL CLOSET',
                                  style: TextStyle(
                                    color: AppColors.white,
                                    fontSize: 10,
                                    letterSpacing: 1.5,
                                  ),
                                ),
                                SizedBox(height: 10),
                                Text(
                                  'Every piece\nhas its own story.',
                                  style: TextStyle(
                                    color: AppColors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    height: 1.4,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            width: 75,
                            height: 75,
                            decoration: BoxDecoration(
                              color: AppColors.white.withValues(alpha: 0.15),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.checkroom_rounded,
                              color: AppColors.champagneGold,
                              size: 42,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),
                    Row(
                      children: [
                        Icon(Icons.inventory_2_outlined,
                            color: primaryColor, size: 21),
                        const SizedBox(width: 9),
                        Text(
                          '${ClothingData.items.length} Items in your wardrobe',
                          style: TextStyle(
                            color: textColor,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    TextField(
                      onChanged: (value) {
                        setState(() => searchQuery = value);
                      },
                      style: TextStyle(color: textColor),
                      decoration: InputDecoration(
                        hintText: 'Search your clothes...',
                        hintStyle: TextStyle(
                          color: secondaryTextColor,
                          fontSize: 13,
                        ),
                        prefixIcon:
                            Icon(Icons.search_rounded, color: primaryColor),
                        filled: true,
                        fillColor: surfaceColor,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(
                            color: primaryColor,
                            width: 1.3,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 25),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Categories',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                        ),
                        TextButton(
                          onPressed: _openCategories,
                          child: Text(
                            'See All',
                            style: TextStyle(
                              color: primaryColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 42,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: categories.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 9),
                        itemBuilder: (context, index) {
                          final category = categories[index];
                          final isSelected = selectedCategory == category;

                          return GestureDetector(
                            onTap: () {
                              setState(() => selectedCategory = category);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 17,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected ? primaryColor : surfaceColor,
                                borderRadius: BorderRadius.circular(22),
                              ),
                              child: Text(
                                category,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: isSelected
                                      ? AppColors.white
                                      : secondaryTextColor,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 25),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          selectedCategory == 'All'
                              ? 'All Pieces'
                              : selectedCategory,
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                        ),
                        Text(
                          '${filteredItems.length} items',
                          style: TextStyle(
                            fontSize: 12,
                            color: secondaryTextColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.69,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final item = filteredItems[index];
                    return _buildClothingCard(context, item);
                  },
                  childCount: filteredItems.length,
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(30),
                child: Center(
                  child: filteredItems.isEmpty
                      ? Text(
                          'No items found.',
                          style: TextStyle(color: secondaryTextColor),
                        )
                      : Text(
                          'Your style, your collection.',
                          style: TextStyle(
                            color: secondaryTextColor,
                            fontSize: 12,
                          ),
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildClothingCard(BuildContext context, ClothingItem item) {
    return GestureDetector(
      onTap: () => _openItemDetails(item),
      child: Container(
        decoration: BoxDecoration(
          color: surfaceColor,
          borderRadius: BorderRadius.circular(20),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(color: iconBackgroundColor),
                    child: _itemImage(item),
                  ),
                  Positioned(
                    top: 9,
                    right: 9,
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          item.isFavorite = !item.isFavorite;
                        });
                      },
                      child: Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: surfaceColor,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          item.isFavorite
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          size: 19,
                          color:
                              item.isFavorite ? Colors.redAccent : primaryColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: textColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '${item.category} • ${item.color}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: secondaryTextColor,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getItemIcon(String category) {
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
        return Icons.accessibility_new_rounded;
      default:
        return Icons.checkroom_rounded;
    }
  }
}
