import '../repositories/favorite_repository.dart';

class ToggleFavoriteUseCase {
  final FavoriteRepository _repository;

  ToggleFavoriteUseCase(this._repository);

  Future<bool> call(String userId, String productId) async {
    final isFav = await _repository.isFavorite(userId, productId);
    if (isFav) {
      await _repository.removeFavorite(userId, productId);
      return false;
    } else {
      await _repository.addFavorite(userId, productId);
      return true;
    }
  }
}