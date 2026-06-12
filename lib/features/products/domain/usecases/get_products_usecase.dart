import '../entities/product_entity.dart';
import '../repositories/product_repository.dart';

class GetProductsParams {
  final String? category;
  final String? query;
  final double? minPrice;
  final double? maxPrice;
  final String? sortBy;

  const GetProductsParams({
    this.category,
    this.query,
    this.minPrice,
    this.maxPrice,
    this.sortBy,
  });
}

class GetProductsUseCase {
  final ProductRepository _repository;

  GetProductsUseCase(this._repository);

  Future<List<ProductEntity>> call(GetProductsParams params) async {
    return await _repository.getProducts(
      category: params.category,
      query: params.query,
      minPrice: params.minPrice,
      maxPrice: params.maxPrice,
      sortBy: params.sortBy,
    );
  }
}