// Modèle de propriété simple
class Property {
  final String id;
  final String title;
  final String location;
  final String price;
  final String imageUrl;
  final int beds;
  final int baths;
  final double rating;
  final bool isFavorite;
  final String type;

  Property({
    required this.id,
    required this.title,
    required this.location,
    required this.price,
    required this.imageUrl,
    required this.beds,
    required this.baths,
    required this.rating,
    this.isFavorite = false,
    required this.type,
  });
}
