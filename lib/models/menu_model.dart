class MenuModel {
  final String name;
  final int price;
  final String image;
  final String description;
  bool isFavorite;

  MenuModel({
    required this.name,
    required this.price,
    required this.image,
    required this.description,
    this.isFavorite = false,
  });
}

