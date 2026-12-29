import '../models/clothing_item.dart';

class ClothingData {
  static final List<ClothingItem> items = [
    ClothingItem(
      id: '1',
      name: 'Elegant Beige Dress',
      category: 'Dresses',
      image: 'assets/images/beige_dress.png',
      color: 'Beige',
      season: 'Spring',
      description: 'An elegant dress for a soft and classy look.',
    ),
    ClothingItem(
      id: '2',
      name: 'Classic Black Bag',
      category: 'Bags',
      image: 'assets/images/black_bag.png',
      color: 'Black',
      season: 'All Seasons',
      description: 'A timeless bag for everyday elegance.',
    ),
    ClothingItem(
      id: '3',
      name: 'White Sneakers',
      category: 'Shoes',
      image: 'assets/images/white_sneakers.png',
      color: 'White',
      season: 'All Seasons',
      description: 'Comfortable sneakers for casual outfits.',
    ),
    ClothingItem(
      id: '4',
      name: 'Mauve Blouse',
      category: 'Tops',
      image: 'assets/images/mauve_blouse.png',
      color: 'Mauve',
      season: 'Autumn',
      description: 'A beautiful mauve blouse with a feminine style.',
    ),
    ClothingItem(
      id: '5',
      name: 'Wide Leg Trousers',
      category: 'Pants',
      image: 'assets/images/beige_trousers.png',
      color: 'Beige',
      season: 'All Seasons',
      description: 'Elegant trousers with a modern fit.',
    ),
  ];
}
