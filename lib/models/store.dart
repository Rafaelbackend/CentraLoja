import 'product.dart';

class Store {
  final String id;
  final String name;
  final String slug;
  final String whatsapp;
  final String category;
  final String? logoUrl;
  final String? bannerUrl;
  final double rating;
  final String description;
  final List<Product> products;

  const Store({
    required this.id,
    required this.name,
    required this.slug,
    required this.whatsapp,
    required this.category,
    this.logoUrl,
    this.bannerUrl,
    this.rating = 4.8,
    this.description = '',
    required this.products,
  });
}
