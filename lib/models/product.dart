class Product {
  String name;
  num price; // Changed from double to num to accept both int and double
  String image;
  bool isFavorite;

  Product({
    required this.name,
    required this.price,
    required this.image,
    this.isFavorite = false,
  });
}
