class ApiEndpoints {
  ApiEndpoints._();

  // Auth
  static const String register = '/auth/register';
  static const String login = '/auth/login';
  static const String logout = '/auth/logout';
  static const String refreshToken = '/auth/refresh';
  static const String profile = '/auth/profile';

  // Products
  static const String products = '/products';
  static const String productDetail = '/products/{id}';
  static const String searchProducts = '/products/search';
  static const String categories = '/products/categories';

  // Favorites
  static const String favorites = '/favorites';
  static const String addFavorite = '/favorites/{id}';
  static const String removeFavorite = '/favorites/{id}';

  // Orders
  static const String orders = '/orders';
  static const String orderDetail = '/orders/{id}';
  static const String createOrder = '/orders/create';

  // Listings
  static const String listings = '/listings';
  static const String createListing = '/listings/create';
  static const String updateListing = '/listings/{id}';
  static const String deleteListing = '/listings/{id}';
}