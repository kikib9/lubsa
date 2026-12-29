import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../models/clothing_item.dart';
import '../../data/clothing_data.dart';

class AddItemScreen extends StatefulWidget {
  const AddItemScreen({super.key});

  @override
  State<AddItemScreen> createState() => _AddItemScreenState();
}

class _AddItemScreenState extends State<AddItemScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final colorController = TextEditingController();
  final descriptionController = TextEditingController();

  String selectedCategory = 'Dresses';
  String selectedSeason = 'All Seasons';

  bool get isDark => Theme.of(context).brightness == Brightness.dark;

  Color get textColor => Theme.of(context).colorScheme.onSurface;

  Color get surfaceColor => Theme.of(context).colorScheme.surface;

  Color get secondaryTextColor =>
      isDark ? AppColors.dustyMauve : AppColors.deepMauve;

  Color get fieldColor => isDark ? const Color(0xFF302832) : AppColors.white;

  Color get borderColor =>
      isDark ? const Color(0xFF493B4D) : AppColors.warmNude;

  Color get accentColor => isDark ? AppColors.dustyMauve : AppColors.deepMauve;

  @override
  void dispose() {
    nameController.dispose();
    colorController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  void _saveItem() {
    if (!_formKey.currentState!.validate()) return;

    final newItem = ClothingItem(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: nameController.text.trim(),
      category: selectedCategory,
      image: '',
      color: colorController.text.trim(),
      season: selectedSeason,
      description: descriptionController.text.trim(),
    );

    ClothingData.items.add(newItem);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text(
          'Your clothing item was added successfully!',
        ),
        backgroundColor: accentColor,
      ),
    );

    Navigator.pop(context, true);
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(color: secondaryTextColor),
      prefixIcon: Icon(
        icon,
        color: accentColor,
      ),
      filled: true,
      fillColor: fieldColor,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 17,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(
          color: borderColor,
          width: isDark ? 1 : 0,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(
          color: accentColor,
          width: 1.5,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(
          color: Colors.redAccent,
        ),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(
          color: Colors.redAccent,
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
        iconTheme: IconThemeData(color: textColor),
        title: Text(
          'Add New Item',
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22, 15, 22, 30),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Add to Your Collection',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Give your new piece a place in your wardrobe.',
                style: TextStyle(
                  fontSize: 13,
                  color: secondaryTextColor,
                ),
              ),
              const SizedBox(height: 25),
              Container(
                width: double.infinity,
                height: 145,
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF493B4D) : AppColors.warmNude,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.checkroom_rounded,
                      size: 48,
                      color:
                          isDark ? AppColors.dustyMauve : AppColors.deepMauve,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Clothing Preview',
                      style: TextStyle(
                        color:
                            isDark ? AppColors.dustyMauve : AppColors.deepMauve,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),
              TextFormField(
                controller: nameController,
                style: TextStyle(color: textColor),
                decoration: _inputDecoration(
                  'Item Name',
                  Icons.label_outline_rounded,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter the item name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 17),
              DropdownButtonFormField<String>(
                value: selectedCategory,
                dropdownColor: surfaceColor,
                style: TextStyle(
                  color: textColor,
                  fontSize: 14,
                ),
                iconEnabledColor: accentColor,
                decoration: _inputDecoration(
                  'Category',
                  Icons.category_outlined,
                ),
                items: categories.map((category) {
                  return DropdownMenuItem(
                    value: category,
                    child: Text(
                      category,
                      style: TextStyle(color: textColor),
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      selectedCategory = value;
                    });
                  }
                },
              ),
              const SizedBox(height: 17),
              TextFormField(
                controller: colorController,
                style: TextStyle(color: textColor),
                decoration: _inputDecoration(
                  'Color',
                  Icons.palette_outlined,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter the item color';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 17),
              DropdownButtonFormField<String>(
                value: selectedSeason,
                dropdownColor: surfaceColor,
                style: TextStyle(
                  color: textColor,
                  fontSize: 14,
                ),
                iconEnabledColor: accentColor,
                decoration: _inputDecoration(
                  'Season',
                  Icons.wb_sunny_outlined,
                ),
                items: seasons.map((season) {
                  return DropdownMenuItem(
                    value: season,
                    child: Text(
                      season,
                      style: TextStyle(color: textColor),
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      selectedSeason = value;
                    });
                  }
                },
              ),
              const SizedBox(height: 17),
              TextFormField(
                controller: descriptionController,
                style: TextStyle(color: textColor),
                maxLines: 4,
                decoration: _inputDecoration(
                  'Description',
                  Icons.notes_rounded,
                ),
              ),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: _saveItem,
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        isDark ? const Color(0xFF493B4D) : AppColors.deepMauve,
                    foregroundColor:
                        isDark ? AppColors.champagneGold : AppColors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text(
                    'SAVE TO WARDROBE',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  final List<String> categories = [
    'Dresses',
    'Tops',
    'Pants',
    'Bags',
    'Shoes',
    'Accessories',
  ];

  final List<String> seasons = [
    'Spring',
    'Summer',
    'Autumn',
    'Winter',
    'All Seasons',
  ];
}
