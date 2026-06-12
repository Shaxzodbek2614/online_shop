import '../../../products/domain/entities/product_entity.dart';
import '../repositories/favorite_repository.dart';

class GetFavoritesUseCase {
  final FavoriteRepository _repository;

  GetFavoritesUseCase(this._repository);

  Future<List<ProductEntity>> call(String userId) async {
    return await _repository.getFavorites(userId);
  }
}