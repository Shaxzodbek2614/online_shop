import '../entities/product_entity.dart';

abstract class ProductRepository {
  Future<List<ProductEntity>> getProducts({
    String? category,
    String? query,
    double? minPrice,
    double? maxPrice,
    String? sortBy,
  });

  Future<ProductEntity> getProductById(String id);

  Future<List<ProductEntity>> searchProducts(String query);

  Future<List<String>> getCategories();

  Future<List<ProductEntity>> getSimilarProducts(String productId);
}