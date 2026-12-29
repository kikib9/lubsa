class ClothingItem {
  String id;
  String name;
  String category;
  String image;
  String color;
  String season;
  String description;
  bool isFavorite;

  ClothingItem({
    required this.id,
    required this.name,
    required this.category,
    required this.image,
    required this.color,
    required this.season,
    required this.description,
    this.isFavorite = false,
  });
}
