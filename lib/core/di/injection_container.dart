import 'package:get_it/get_it.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dio/dio.dart';

import '../../features/auth/data/repositories/mock_auth_repository_impl.dart';
import '../../features/favorites/data/repositories/mock_favorite_repository_impl.dart';
import '../../features/favorites/domain/repositories/favorite_repository.dart';
import '../../features/favorites/domain/usecases/check_favorite_usecase.dart';
import '../../features/favorites/domain/usecases/get_favorites_usecase.dart';
import '../../features/favorites/domain/usecases/toggle_favorite_usecase.dart';
import '../../features/favorites/presentation/providers/favorite_provider.dart';
import '../../features/products/data/repositories/mock_product_repository_impl.dart';
import '../../features/products/domain/repositories/product_repository.dart';
import '../../features/products/domain/usecases/get_categories_usecase.dart';
import '../../features/products/domain/usecases/get_product_detail_usecase.dart';
import '../../features/products/domain/usecases/get_products_usecase.dart';
import '../../features/products/domain/usecases/search_products_usecase.dart';
import '../../features/products/presentation/providers/product_provider.dart';
import '../network/dio_client.dart';

// Auth
import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/datasources/auth_local_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/register_usecase.dart';
import '../../features/auth/domain/usecases/login_usecase.dart';
import '../../features/auth/domain/usecases/logout_usecase.dart';
import '../../features/auth/presentation/providers/auth_provider.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => const FlutterSecureStorage());

  // Core
  sl.registerLazySingleton(() => DioClient(sl()));

  // Features
  _initAuth();
  _initProducts();
  _initFavorites();
}

void _initFavorites() {
  sl.registerLazySingleton<FavoriteRepository>(
        () => MockFavoriteRepositoryImpl(
      sharedPreferences: sl(),
      productRepository: sl<ProductRepository>() as MockProductRepositoryImpl,
    ),
  );

  sl.registerLazySingleton(() => GetFavoritesUseCase(sl()));
  sl.registerLazySingleton(() => ToggleFavoriteUseCase(sl()));
  sl.registerLazySingleton(() => CheckFavoriteUseCase(sl()));

  sl.registerFactory(
        () => FavoriteProvider(
      getFavoritesUseCase: sl(),
      toggleFavoriteUseCase: sl(),
      checkFavoriteUseCase: sl(),
    ),
  );
}

void _initProducts() {
  sl.registerLazySingleton<ProductRepository>(
        () => MockProductRepositoryImpl(),
  );

  sl.registerLazySingleton(() => GetProductsUseCase(sl()));
  sl.registerLazySingleton(() => SearchProductsUseCase(sl()));
  sl.registerLazySingleton(() => GetProductDetailUseCase(sl()));
  sl.registerLazySingleton(() => GetCategoriesUseCase(sl()));

  sl.registerFactory(
        () => ProductProvider(
      getProductsUseCase: sl(),
      searchProductsUseCase: sl(),
      getProductDetailUseCase: sl(),
      getCategoriesUseCase: sl(),
    ),
  );
}

void _initAuth() {
  // Datasources
  sl.registerLazySingleton<AuthRemoteDataSource>(
        () => AuthRemoteDataSourceImpl(sl<DioClient>().dio),
  );
  sl.registerLazySingleton<AuthLocalDataSource>(
        () => AuthLocalDataSourceImpl(
      secureStorage: sl(),
      sharedPreferences: sl(),
    ),
  );

  // Repository
  sl.registerLazySingleton<AuthRepository>(
        () => MockAuthRepositoryImpl(sl()),
  );

  // Usecases
  sl.registerLazySingleton(() => RegisterUseCase(sl()));
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => LogoutUseCase(sl()));

  // Provider
  sl.registerFactory(
        () => AuthProvider(
      registerUseCase: sl(),
      loginUseCase: sl(),
      logoutUseCase: sl(),
    ),
  );
}