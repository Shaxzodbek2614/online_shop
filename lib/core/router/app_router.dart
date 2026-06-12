import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/providers/auth_provider.dart';
import '../../features/favorites/presentation/pages/favorites_page.dart';
import '../../features/products/presentation/pages/home_page.dart';
import '../../features/products/presentation/pages/product_detail_page.dart';

class AppRouter {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String productDetail = '/product/:id';
  static const String favorites = '/favorites';
  static const String orders = '/orders';
  static const String createListing = '/listing/create';
  static const String profile = '/profile';

  static GoRouter router(BuildContext context) {
    return GoRouter(
      initialLocation: login,
      redirect: (context, state) {
        final authProvider = context.read<AuthProvider>();
        final isLoggedIn = authProvider.isAuthenticated;
        final isAuthRoute =
            state.matchedLocation == login ||
                state.matchedLocation == register;

        if (!isLoggedIn && !isAuthRoute) return login;
        if (isLoggedIn && isAuthRoute) return home;
        return null;
      },
      routes: [
        GoRoute(
          path: favorites,
          builder: (context, state) => const FavoritesPage(),
        ),
        GoRoute(
          path: home,
          builder: (context, state) => const HomePage(),
        ),
        GoRoute(
          path: '/product/:id',
          builder: (context, state) => ProductDetailPage(
            productId: state.pathParameters['id']!,
          ),
        ),
        GoRoute(
          path: login,
          builder: (context, state) => const LoginPage(),
        ),
        GoRoute(
          path: register,
          builder: (context, state) => const RegisterPage(),
        ),
        GoRoute(
          path: home,
          builder: (context, state) => const Scaffold(
            body: Center(child: Text('Home Page - keyingi bosqich')),
          ),
        ),
      ],
    );
  }
}