class Product {
  final String id;
  final String name;
  final String? description;
  final double? price;
  final String? imageUrl;
  final String category;

  const Product({
    required this.id,
    required this.name,
    this.description,
    this.price,
    this.imageUrl,
    this.category = 'Cardápio',
  });
}
