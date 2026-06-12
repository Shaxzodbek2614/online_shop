import 'package:equatable/equatable.dart';

class ProductEntity extends Equatable {
  final String id;
  final String name;
  final String description;
  final double price;
  final String category;
  final List<String> images;
  final String condition;
  final double rating;
  final int reviewCount;
  final int stock;
  final String sellerId;
  final String sellerName;
  final DateTime createdAt;

  const ProductEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.images,
    required this.condition,
    required this.rating,
    required this.reviewCount,
    required this.stock,
    required this.sellerId,
    required this.sellerName,
    required this.createdAt,
  });

  bool get isAvailable => stock > 0;

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    price,
    category,
    images,
    condition,
    rating,
    reviewCount,
    stock,
    sellerId,
    sellerName,
    createdAt,
  ];
}