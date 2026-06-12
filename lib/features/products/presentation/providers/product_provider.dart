import 'package:flutter/material.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/usecases/get_products_usecase.dart';
import '../../domain/usecases/search_products_usecase.dart';
import '../../domain/usecases/get_product_detail_usecase.dart';
import '../../domain/usecases/get_categories_usecase.dart';

enum ProductStatus { initial, loading, loaded, error }

class ProductProvider extends ChangeNotifier {
  final GetProductsUseCase _getProductsUseCase;
  final SearchProductsUseCase _searchProductsUseCase;
  final GetProductDetailUseCase _getProductDetailUseCase;
  final GetCategoriesUseCase _getCategoriesUseCase;

  ProductStatus _status = ProductStatus.initial;
  List<ProductEntity> _products = [];
  List<ProductEntity> _searchResults = [];
  List<String> _categories = [];
  ProductEntity? _selectedProduct;
  List<ProductEntity> _similarProducts = [];
  String? _errorMessage;
  String _selectedCategory = 'Barchasi';
  String _sortBy = 'newest';
  bool _isSearching = false;

  ProductProvider({
    required GetProductsUseCase getProductsUseCase,
    required SearchProductsUseCase searchProductsUseCase,
    required GetProductDetailUseCase getProductDetailUseCase,
    required GetCategoriesUseCase getCategoriesUseCase,
  })  : _getProductsUseCase = getProductsUseCase,
        _searchProductsUseCase = searchProductsUseCase,
        _getProductDetailUseCase = getProductDetailUseCase,
        _getCategoriesUseCase = getCategoriesUseCase;

  ProductStatus get status => _status;
  List<ProductEntity> get products => _products;
  List<ProductEntity> get searchResults => _searchResults;
  List<String> get categories => _categories;
  ProductEntity? get selectedProduct => _selectedProduct;
  List<ProductEntity> get similarProducts => _similarProducts;
  String? get errorMessage => _errorMessage;
  String get selectedCategory => _selectedCategory;
  String get sortBy => _sortBy;
  bool get isSearching => _isSearching;
  bool get isLoading => _status == ProductStatus.loading;

  Future<void> loadProducts() async {
    _status = ProductStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final results = await _getProductsUseCase(
        GetProductsParams(
          category: _selectedCategory,
          sortBy: _sortBy,
        ),
      );
      _products = results;
      _status = ProductStatus.loaded;
    } catch (e) {
      _status = ProductStatus.error;
      _errorMessage = e.toString().replaceAll('Exception: ', '');
    }
    notifyListeners();
  }

  Future<void> loadCategories() async {
    try {
      _categories = await _getCategoriesUseCase();
      notifyListeners();
    } catch (_) {}
  }

  Future<void> searchProducts(String query) async {
    if (query.isEmpty) {
      _isSearching = false;
      _searchResults = [];
      notifyListeners();
      return;
    }

    _isSearching = true;
    _status = ProductStatus.loading;
    notifyListeners();

    try {
      _searchResults = await _searchProductsUseCase(query);
      _status = ProductStatus.loaded;
    } catch (e) {
      _status = ProductStatus.error;
      _errorMessage = e.toString().replaceAll('Exception: ', '');
    }
    notifyListeners();
  }

  Future<void> loadProductDetail(String id) async {
    _status = ProductStatus.loading;
    _selectedProduct = null;
    notifyListeners();

    try {
      _selectedProduct = await _getProductDetailUseCase(id);
      _status = ProductStatus.loaded;
    } catch (e) {
      _status = ProductStatus.error;
      _errorMessage = e.toString().replaceAll('Exception: ', '');
    }
    notifyListeners();
  }

  void selectCategory(String category) {
    _selectedCategory = category;
    _isSearching = false;
    loadProducts();
  }

  void setSortBy(String sortBy) {
    _sortBy = sortBy;
    loadProducts();
  }

  void clearSearch() {
    _isSearching = false;
    _searchResults = [];
    notifyListeners();
  }
}