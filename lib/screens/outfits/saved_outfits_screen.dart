import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../data/outfit_data.dart';

class SavedOutfitsScreen extends StatefulWidget {
  const SavedOutfitsScreen({super.key});

  @override
  State<SavedOutfitsScreen> createState() => _SavedOutfitsScreenState();
}

class _SavedOutfitsScreenState extends State<SavedOutfitsScreen> {
  bool get isDark => Theme.of(context).brightness == Brightness.dark;

  Color get textColor => isDark ? AppColors.white : AppColors.darkPlum;

  Color get secondaryColor =>
      isDark ? const Color(0xFFC5A3B9) : AppColors.deepMauve;

  Color get surfaceColor => isDark ? const Color(0xFF302832) : AppColors.white;

  Color get accentColor =>
      isDark ? const Color(0xFF493B4D) : AppColors.deepMauve;

  Color get iconBackground =>
      isDark ? const Color(0xFF493B4D) : AppColors.warmNude;

  void _showOutfitDetails(BuildContext context, outfit) {
    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? const Color(0xFF302832) : AppColors.mauveMist,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(28),
        ),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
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
                const SizedBox(height: 25),
                const Icon(
                  Icons.auto_awesome,
                  color: AppColors.champagneGold,
                  size: 35,
                ),
                const SizedBox(height: 15),
                Text(
                  outfit.name,
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Occasion: ${outfit.occasion}',
                  style: TextStyle(
                    fontSize: 14,
                    color: secondaryColor,
                  ),
                ),
                const SizedBox(height: 25),
                Text(
                  'Outfit Pieces',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 15),
                ...outfit.items.map<Widget>((item) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: surfaceColor,
                      borderRadius: BorderRadius.circular(17),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.checkroom_rounded,
                          color: secondaryColor,
                          size: 28,
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.name,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: textColor,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                '${item.category} • ${item.color}',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: secondaryColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }),
                const SizedBox(height: 15),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: accentColor,
                      foregroundColor:
                          isDark ? AppColors.champagneGold : AppColors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: const Text('CLOSE'),
                  ),
                ),
                const SizedBox(height: 15),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final outfits = OutfitData.savedOutfits;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        title: Text(
          'Saved Outfits',
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: IconThemeData(
          color: textColor,
        ),
      ),
      body: outfits.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.checkroom_rounded,
                    size: 65,
                    color: secondaryColor,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No saved outfits yet',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Create your first outfit!',
                    style: TextStyle(
                      color: secondaryColor,
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: outfits.length,
              itemBuilder: (context, index) {
                final outfit = outfits[index];

                return InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () {
                    _showOutfitDetails(context, outfit);
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(17),
                    decoration: BoxDecoration(
                      color: surfaceColor,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isDark
                            ? const Color(0xFF594B5A)
                            : AppColors.warmNude,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 55,
                          height: 55,
                          decoration: BoxDecoration(
                            color: iconBackground,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(
                            Icons.checkroom_rounded,
                            color: isDark
                                ? AppColors.champagneGold
                                : AppColors.deepMauve,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                outfit.name,
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                  color: textColor,
                                ),
                              ),
                              const SizedBox(height: 7),
                              Text(
                                outfit.occasion,
                                style: TextStyle(
                                  color: secondaryColor,
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(height: 7),
                              Text(
                                '${outfit.items.length} pieces',
                                style: TextStyle(
                                  color: secondaryColor,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: secondaryColor,
                          size: 17,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
