import '../../domain/entities/product_entity.dart';

class ProductModel extends ProductEntity {
  const ProductModel({
    required super.id,
    required super.name,
    required super.description,
    required super.price,
    required super.category,
    required super.images,
    required super.condition,
    required super.rating,
    required super.reviewCount,
    required super.stock,
    required super.sellerId,
    required super.sellerName,
    required super.createdAt,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      category: json['category'] as String,
      images: List<String>.from(json['images'] as List),
      condition: json['condition'] as String,
      rating: (json['rating'] as num).toDouble(),
      reviewCount: json['review_count'] as int,
      stock: json['stock'] as int,
      sellerId: json['seller_id'] as String,
      sellerName: json['seller_name'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'category': category,
      'images': images,
      'condition': condition,
      'rating': rating,
      'review_count': reviewCount,
      'stock': stock,
      'seller_id': sellerId,
      'seller_name': sellerName,
      'created_at': createdAt.toIso8601String(),
    };
  }
}