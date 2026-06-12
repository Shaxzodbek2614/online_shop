import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

import '../../domain/repositories/favorite_repository.dart';
import '../../../products/domain/entities/product_entity.dart';
import '../../../products/data/repositories/mock_product_repository_impl.dart';

class MockFavoriteRepositoryImpl implements FavoriteRepository {
  final SharedPreferences _sharedPreferences;
  final MockProductRepositoryImpl _productRepository;

  static const String _favKey = 'favorites';

  MockFavoriteRepositoryImpl({
    required SharedPreferences sharedPreferences,
    required MockProductRepositoryImpl productRepository,
  })  : _sharedPreferences = sharedPreferences,
        _productRepository = productRepository;

  Future<Map<String, List<String>>> _loadAll() async {
    final raw = _sharedPreferences.getString(_favKey);
    if (raw == null) return {};
    return Map<String, List<String>>.from(
      (jsonDecode(raw) as Map).map(
            (k, v) => MapEntry(k as String, List<String>.from(v as List)),
      ),
    );
  }

  Future<void> _saveAll(Map<String, List<String>> data) async {
    await _sharedPreferences.setString(_favKey, jsonEncode(data));
  }

  @override
  Future<List<ProductEntity>> getFavorites(String userId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final all = await _loadAll();
    final productIds = all[userId] ?? [];

    final products = <ProductEntity>[];
    for (final id in productIds) {
      try {
        final product = await _productRepository.getProductById(id);
        products.add(product);
      } catch (_) {}
    }
    return products;
  }

  @override
  Future<void> addFavorite(String userId, String productId) async {
    final all = await _loadAll();
    final list = all[userId] ?? [];
    if (!list.contains(productId)) {
      list.add(productId);
      all[userId] = list;
      await _saveAll(all);
    }
  }

  @override
  Future<void> removeFavorite(String userId, String productId) async {
    final all = await _loadAll();
    final list = all[userId] ?? [];
    list.remove(productId);
    all[userId] = list;
    await _saveAll(all);
  }

  @override
  Future<bool> isFavorite(String userId, String productId) async {
    final all = await _loadAll();
    final list = all[userId] ?? [];
    return list.contains(productId);
  }
}