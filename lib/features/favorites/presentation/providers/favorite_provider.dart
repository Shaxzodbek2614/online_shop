import 'package:flutter/material.dart';
import '../../../products/domain/entities/product_entity.dart';
import '../../domain/usecases/get_favorites_usecase.dart';
import '../../domain/usecases/toggle_favorite_usecase.dart';
import '../../domain/usecases/check_favorite_usecase.dart';

enum FavoriteStatus { initial, loading, loaded, error }

class FavoriteProvider extends ChangeNotifier {
  final GetFavoritesUseCase _getFavoritesUseCase;
  final ToggleFavoriteUseCase _toggleFavoriteUseCase;
  final CheckFavoriteUseCase _checkFavoriteUseCase;

  FavoriteStatus _status = FavoriteStatus.initial;
  List<ProductEntity> _favorites = [];
  final Set<String> _favoriteIds = {};
  String? _errorMessage;

  FavoriteProvider({
    required GetFavoritesUseCase getFavoritesUseCase,
    required ToggleFavoriteUseCase toggleFavoriteUseCase,
    required CheckFavoriteUseCase checkFavoriteUseCase,
  })  : _getFavoritesUseCase = getFavoritesUseCase,
        _toggleFavoriteUseCase = toggleFavoriteUseCase,
        _checkFavoriteUseCase = checkFavoriteUseCase;

  FavoriteStatus get status => _status;
  List<ProductEntity> get favorites => _favorites;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _status == FavoriteStatus.loading;

  bool isFavorite(String productId) => _favoriteIds.contains(productId);

  Future<void> loadFavorites(String userId) async {
    _status = FavoriteStatus.loading;
    notifyListeners();

    try {
      _favorites = await _getFavoritesUseCase(userId);
      _favoriteIds.clear();
      _favoriteIds.addAll(_favorites.map((p) => p.id));
      _status = FavoriteStatus.loaded;
    } catch (e) {
      _status = FavoriteStatus.error;
      _errorMessage = e.toString().replaceAll('Exception: ', '');
    }
    notifyListeners();
  }

  Future<void> toggleFavorite(String userId, String productId) async {
    try {
      final isNowFav = await _toggleFavoriteUseCase(userId, productId);
      if (isNowFav) {
        _favoriteIds.add(productId);
      } else {
        _favoriteIds.remove(productId);
        _favorites.removeWhere((p) => p.id == productId);
      }
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      notifyListeners();
    }
  }
}