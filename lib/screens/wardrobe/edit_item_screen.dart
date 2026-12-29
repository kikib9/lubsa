import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../models/clothing_item.dart';

class EditItemScreen extends StatefulWidget {
  final ClothingItem item;

  const EditItemScreen({
    super.key,
    required this.item,
  });

  @override
  State<EditItemScreen> createState() => _EditItemScreenState();
}

class _EditItemScreenState extends State<EditItemScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController nameController;
  late TextEditingController colorController;
  late TextEditingController descriptionController;

  late String selectedCategory;
  late String selectedSeason;

  bool get isDark => Theme.of(context).brightness == Brightness.dark;

  Color get textColor => isDark ? AppColors.white : AppColors.darkPlum;

  Color get secondaryColor =>
      isDark ? const Color(0xFFC5A3B9) : AppColors.deepMauve;

  Color get surfaceColor => isDark ? const Color(0xFF302832) : AppColors.white;

  Color get borderColor =>
      isDark ? const Color(0xFF594B5A) : AppColors.warmNude;

  Color get accentColor =>
      isDark ? const Color(0xFF493B4D) : AppColors.deepMauve;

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

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(
      text: widget.item.name,
    );

    colorController = TextEditingController(
      text: widget.item.color,
    );

    descriptionController = TextEditingController(
      text: widget.item.description,
    );

    selectedCategory = categories.contains(widget.item.category)
        ? widget.item.category
        : categories.first;

    selectedSeason = seasons.contains(widget.item.season)
        ? widget.item.season
        : seasons.last;
  }

  @override
  void dispose() {
    nameController.dispose();
    colorController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  void _saveChanges() {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      widget.item.name = nameController.text.trim();
      widget.item.category = selectedCategory;
      widget.item.color = colorController.text.trim();
      widget.item.season = selectedSeason;
      widget.item.description = descriptionController.text.trim();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Item updated successfully!'),
        backgroundColor: accentColor,
      ),
    );

    Navigator.pop(context, true);
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.w600,
          fontSize: 14,
        ),
      ),
    );
  }

  InputDecoration _fieldDecoration({String hint = ''}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: secondaryColor.withOpacity(0.7)),
      filled: true,
      fillColor: surfaceColor,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 15,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(
          color: secondaryColor,
          width: 1.5,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Colors.redAccent),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(
          color: Colors.redAccent,
          width: 1.5,
        ),
      ),
    );
  }

  Widget _buildField({
    required String label,
    required TextEditingController controller,
    String hint = '',
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(label),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          style: TextStyle(color: textColor),
          cursorColor: secondaryColor,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'This field is required';
            }
            return null;
          },
          decoration: _fieldDecoration(hint: hint),
        ),
      ],
    );
  }

  Widget _buildDropdown({
    required String label,
    required String value,
    required List<String> options,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(label),
        DropdownButtonFormField<String>(
          value: value,
          isExpanded: true,
          dropdownColor: surfaceColor,
          style: TextStyle(color: textColor),
          decoration: _fieldDecoration(),
          items: options.map((option) {
            return DropdownMenuItem(
              value: option,
              child: Text(
                option,
                style: TextStyle(color: textColor),
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text(
          'EDIT ITEM',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        foregroundColor: textColor,
        elevation: 0,
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Refine Your Style',
                  style: TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Update your clothing details and keep your wardrobe organized.',
                  style: TextStyle(
                    color: secondaryColor,
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 28),
                Center(
                  child: Container(
                    width: 105,
                    height: 105,
                    decoration: BoxDecoration(
                      color:
                          isDark ? const Color(0xFF493B4D) : AppColors.warmNude,
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: Icon(
                      Icons.edit_outlined,
                      color: isDark
                          ? AppColors.champagneGold
                          : AppColors.deepMauve,
                      size: 45,
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                _buildField(
                  label: 'Item Name',
                  controller: nameController,
                  hint: 'Enter item name',
                ),
                const SizedBox(height: 20),
                _buildDropdown(
                  label: 'Category',
                  value: selectedCategory,
                  options: categories,
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        selectedCategory = value;
                      });
                    }
                  },
                ),
                const SizedBox(height: 20),
                _buildField(
                  label: 'Color',
                  controller: colorController,
                  hint: 'Enter color',
                ),
                const SizedBox(height: 20),
                _buildDropdown(
                  label: 'Season',
                  value: selectedSeason,
                  options: seasons,
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        selectedSeason = value;
                      });
                    }
                  },
                ),
                const SizedBox(height: 20),
                _buildField(
                  label: 'Description',
                  controller: descriptionController,
                  hint: 'Describe your clothing item',
                  maxLines: 4,
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: _saveChanges,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: accentColor,
                      foregroundColor:
                          isDark ? AppColors.champagneGold : AppColors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      'SAVE CHANGES',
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
      ),
    );
  }
}
