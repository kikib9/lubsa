
import 'clothing_item.dart';

class Outfit {
  String id;
  String name;
  String occasion;
  List<ClothingItem> items;

  Outfit({
    required this.id,
    required this.name,
    required this.occasion,
    required this.items,
  });
}
