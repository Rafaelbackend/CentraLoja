import 'package:cloud_firestore/cloud_firestore.dart';
import 'product.dart';

class CatalogProduct {
  final String id, name, category;
  final String? description, imageUrl;
  final double? price;

  const CatalogProduct({
    required this.id,
    required this.name,
    required this.category,
    this.description,
    this.imageUrl,
    this.price,
  });

  factory CatalogProduct.fromFirestore(DocumentSnapshot doc) {
    final j = doc.data() as Map<String, dynamic>;
    return CatalogProduct(
      id: doc.id,
      name: j['name'] as String? ?? '',
      category: j['category'] as String? ?? 'Geral',
      description: j['description'] as String?,
      imageUrl: j['imageUrl'] as String?,
      price: (j['price'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toMap() => {
        'name': name,
        'category': category,
        'description': description,
        'imageUrl': imageUrl,
        'price': price,
      };

  Product toProduct() => Product(
        id: id,
        name: name,
        description: description,
        price: price ?? 0,
        imageUrl: imageUrl,
        category: category,
      );
}

class Catalog {
  final String id, ownerId, name, whatsapp, category, description;
  final String? logoUrl, bannerUrl;
  final double rating;
  final bool isActive;

  const Catalog({
    required this.id,
    required this.ownerId,
    required this.name,
    required this.whatsapp,
    required this.category,
    required this.description,
    this.logoUrl,
    this.bannerUrl,
    this.rating = 5.0,
    this.isActive = true,
  });

  factory Catalog.fromFirestore(DocumentSnapshot doc) {
    final j = doc.data() as Map<String, dynamic>;
    return Catalog(
      id: doc.id,
      ownerId: j['ownerId'] as String? ?? '',
      name: j['name'] as String? ?? '',
      whatsapp: j['whatsapp'] as String? ?? '',
      category: j['category'] as String? ?? 'Outros',
      description: j['description'] as String? ?? '',
      logoUrl: j['logoUrl'] as String?,
      bannerUrl: j['bannerUrl'] as String?,
      rating: (j['rating'] as num?)?.toDouble() ?? 5.0,
      isActive: j['isActive'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toMap() => {
        'ownerId': ownerId,
        'name': name,
        'whatsapp': whatsapp,
        'category': category,
        'description': description,
        'logoUrl': logoUrl,
        'bannerUrl': bannerUrl,
        'rating': rating,
        'isActive': isActive,
      };
}
