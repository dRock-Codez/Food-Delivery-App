class Restaurant {
  final String id;
  final String name;
  final String imageUrl;
  final double rating;
  final int deliveryTime;
  final double deliveryFee;
  final List<String> categories;
  final bool isFavorite;

  Restaurant({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.rating,
    required this.deliveryTime,
    required this.deliveryFee,
    required this.categories,
    this.isFavorite = false,
  });
}