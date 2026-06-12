import '../../domain/entities/product_entity.dart';
import '../../domain/repositories/product_repository.dart';
import '../models/product_model.dart';

class MockProductRepositoryImpl implements ProductRepository {
  final List<ProductModel> _mockProducts = [
    ProductModel(
      id: '1',
      name: 'iPhone 14 Pro',
      description: 'Apple iPhone 14 Pro 256GB, zo\'r holat, barcha aksessuarlar bilan',
      price: 12500000,
      category: 'Elektronika',
      images: ['https://picsum.photos/seed/iphone/400/400'],
      condition: 'Yangi',
      rating: 4.8,
      reviewCount: 124,
      stock: 5,
      sellerId: 'seller1',
      sellerName: 'TechShop UZ',
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    ProductModel(
      id: '2',
      name: 'Samsung Galaxy S23',
      description: 'Samsung Galaxy S23 128GB, qora rang, kafolat bor',
      price: 9800000,
      category: 'Elektronika',
      images: ['https://picsum.photos/seed/samsung/400/400'],
      condition: 'Yangi',
      rating: 4.6,
      reviewCount: 89,
      stock: 8,
      sellerId: 'seller2',
      sellerName: 'Mobile World',
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
    ProductModel(
      id: '3',
      name: 'MacBook Air M2',
      description: 'Apple MacBook Air M2 8GB RAM 256GB SSD, kumush rang',
      price: 18900000,
      category: 'Elektronika',
      images: ['https://picsum.photos/seed/macbook/400/400'],
      condition: 'Yangi',
      rating: 4.9,
      reviewCount: 56,
      stock: 3,
      sellerId: 'seller1',
      sellerName: 'TechShop UZ',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    ProductModel(
      id: '4',
      name: 'Nike Air Max 270',
      description: 'Nike Air Max 270, 42 razmer, oq rang, bir marta kiyilgan',
      price: 890000,
      category: 'Kiyim va poyabzal',
      images: ['https://picsum.photos/seed/nike/400/400'],
      condition: 'Ishlatilgan',
      rating: 4.2,
      reviewCount: 34,
      stock: 1,
      sellerId: 'seller3',
      sellerName: 'Fashion Store',
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
    ),
    ProductModel(
      id: '5',
      name: 'Sony WH-1000XM5',
      description: 'Sony noise cancelling quloqchin, ajoyib sifat',
      price: 3200000,
      category: 'Elektronika',
      images: ['https://picsum.photos/seed/sony/400/400'],
      condition: 'Yangi',
      rating: 4.7,
      reviewCount: 201,
      stock: 12,
      sellerId: 'seller2',
      sellerName: 'Mobile World',
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
    ProductModel(
      id: '6',
      name: 'Divan 3 o\'rindiqli',
      description: 'Zamonaviy divan, kulrang, yaxshi holat',
      price: 4500000,
      category: 'Uy-joy',
      images: ['https://picsum.photos/seed/sofa/400/400'],
      condition: 'Ishlatilgan',
      rating: 4.0,
      reviewCount: 12,
      stock: 1,
      sellerId: 'seller4',
      sellerName: 'Home Decor',
      createdAt: DateTime.now().subtract(const Duration(days: 7)),
    ),
    ProductModel(
      id: '7',
      name: 'Adidas Ultraboost 22',
      description: 'Adidas Ultraboost 22, 41 razmer, qora rang, yangi',
      price: 1200000,
      category: 'Kiyim va poyabzal',
      images: ['https://picsum.photos/seed/adidas/400/400'],
      condition: 'Yangi',
      rating: 4.5,
      reviewCount: 67,
      stock: 6,
      sellerId: 'seller3',
      sellerName: 'Fashion Store',
      createdAt: DateTime.now().subtract(const Duration(days: 4)),
    ),
    ProductModel(
      id: '8',
      name: 'iPad Pro 11"',
      description: 'Apple iPad Pro 11 inch, M2 chip, 256GB, Wi-Fi',
      price: 11200000,
      category: 'Elektronika',
      images: ['https://picsum.photos/seed/ipad/400/400'],
      condition: 'Yangi',
      rating: 4.8,
      reviewCount: 93,
      stock: 4,
      sellerId: 'seller1',
      sellerName: 'TechShop UZ',
      createdAt: DateTime.now().subtract(const Duration(days: 6)),
    ),
  ];

  @override
  Future<List<ProductEntity>> getProducts({
    String? category,
    String? query,
    double? minPrice,
    double? maxPrice,
    String? sortBy,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));

    List<ProductModel> results = List.from(_mockProducts);

    if (category != null && category != 'Barchasi') {
      results = results.where((p) => p.category == category).toList();
    }

    if (query != null && query.isNotEmpty) {
      results = results
          .where((p) =>
      p.name.toLowerCase().contains(query.toLowerCase()) ||
          p.description.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }

    if (minPrice != null) {
      results = results.where((p) => p.price >= minPrice).toList();
    }

    if (maxPrice != null) {
      results = results.where((p) => p.price <= maxPrice).toList();
    }

    if (sortBy != null) {
      switch (sortBy) {
        case 'price_asc':
          results.sort((a, b) => a.price.compareTo(b.price));
          break;
        case 'price_desc':
          results.sort((a, b) => b.price.compareTo(a.price));
          break;
        case 'rating':
          results.sort((a, b) => b.rating.compareTo(a.rating));
          break;
        case 'newest':
          results.sort((a, b) => b.createdAt.compareTo(a.createdAt));
          break;
      }
    }

    return results;
  }

  @override
  Future<ProductEntity> getProductById(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _mockProducts.firstWhere(
          (p) => p.id == id,
      orElse: () => throw Exception('Mahsulot topilmadi'),
    );
  }

  @override
  Future<List<ProductEntity>> searchProducts(String query) async {
    return getProducts(query: query);
  }

  @override
  Future<List<String>> getCategories() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return [
      'Barchasi',
      'Elektronika',
      'Kiyim va poyabzal',
      'Uy-joy',
      'Sport',
      'Kitoblar',
      'Avtomobil',
    ];
  }

  @override
  Future<List<ProductEntity>> getSimilarProducts(String productId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final product = await getProductById(productId);
    return _mockProducts
        .where((p) => p.category == product.category && p.id != productId)
        .take(4)
        .toList();
  }
}