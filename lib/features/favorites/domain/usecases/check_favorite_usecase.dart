import '../repositories/favorite_repository.dart';

class CheckFavoriteUseCase {
  final FavoriteRepository _repository;

  CheckFavoriteUseCase(this._repository);

  Future<bool> call(String userId, String productId) async {
    return await _repository.isFavorite(userId, productId);
  }
}