import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/router/app_router.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../favorites/presentation/providers/favorite_provider.dart';
import '../providers/product_provider.dart';
import '../widgets/product_card.dart';
import '../widgets/search_bar_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<ProductProvider>();
      provider.loadProducts();
      provider.loadCategories();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            _buildAppBar(),
            _buildSearchBar(),
            _buildCategories(),
            _buildSortBar(),
            _buildProductGrid(),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Marketplace', style: AppTextStyles.heading2),
                Text(
                  'Eng yaxshi mahsulotlar',
                  style: AppTextStyles.bodySmall,
                ),
              ],
            ),
            Row(
              children: [
                IconButton(
                  onPressed: () => context.push(AppRouter.favorites),
                  icon: const Icon(Icons.favorite_border),
                  color: AppColors.darkGrey,
                ),
                IconButton(
                  onPressed: () => context.push(AppRouter.profile),
                  icon: const Icon(Icons.person_outline),
                  color: AppColors.darkGrey,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: SearchBarWidget(
          onSearch: (query) {
            context.read<ProductProvider>().searchProducts(query);
          },
          onClear: () {
            context.read<ProductProvider>().clearSearch();
          },
        ),
      ),
    );
  }

  Widget _buildCategories() {
    return SliverToBoxAdapter(
      child: Consumer<ProductProvider>(
        builder: (context, provider, _) {
          if (provider.categories.isEmpty) return const SizedBox.shrink();
          return SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: provider.categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final category = provider.categories[index];
                final isSelected = provider.selectedCategory == category;
                return GestureDetector(
                  onTap: () => provider.selectCategory(category),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.surface,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.lightGrey,
                      ),
                    ),
                    child: Text(
                      category,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: isSelected
                            ? AppColors.onPrimary
                            : AppColors.darkGrey,
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.normal,
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildSortBar() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
        child: Consumer<ProductProvider>(
          builder: (context, provider, _) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  provider.isSearching
                      ? '${provider.searchResults.length} ta natija'
                      : '${provider.products.length} ta mahsulot',
                  style: AppTextStyles.bodySmall,
                ),
                DropdownButton<String>(
                  value: provider.sortBy,
                  underline: const SizedBox.shrink(),
                  icon: const Icon(Icons.sort, size: 18),
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.darkGrey,
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'newest',
                      child: Text('Yangi'),
                    ),
                    DropdownMenuItem(
                      value: 'price_asc',
                      child: Text('Arzon'),
                    ),
                    DropdownMenuItem(
                      value: 'price_desc',
                      child: Text('Qimmat'),
                    ),
                    DropdownMenuItem(
                      value: 'rating',
                      child: Text('Reyting'),
                    ),
                  ],
                  onChanged: (value) {
                    if (value != null) provider.setSortBy(value);
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildProductGrid() {
    return Consumer<ProductProvider>(
      builder: (context, provider, _) {
        if (provider.isLoading) {
          return const SliverFillRemaining(
            child: Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            ),
          );
        }

        if (provider.status == ProductStatus.error) {
          return SliverFillRemaining(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 48,
                    color: AppColors.grey,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    provider.errorMessage ?? 'Xatolik yuz berdi',
                    style: AppTextStyles.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: provider.loadProducts,
                    child: const Text('Qayta urinish'),
                  ),
                ],
              ),
            ),
          );
        }

        final products = provider.isSearching
            ? provider.searchResults
            : provider.products;

        if (products.isEmpty) {
          return SliverFillRemaining(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.search_off,
                    size: 48,
                    color: AppColors.grey,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Mahsulot topilmadi',
                    style: AppTextStyles.bodyMedium,
                  ),
                ],
              ),
            ),
          );
        }

        return SliverPadding(
          padding: const EdgeInsets.all(20),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate(
                  (context, index) {
                final product = products[index];
                return ProductCard(
                  product: product,
                  isFavorite: context.watch<FavoriteProvider>().isFavorite(product.id),
                  onTap: () => context.push('/product/${product.id}'),
                  onFavoriteTap: () {
                    final userId = context.read<AuthProvider>().currentUser?.id ?? '';
                    context.read<FavoriteProvider>().toggleFavorite(userId, product.id);
                  },
                );
              },
              childCount: products.length,
            ),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.62,
            ),
          ),
        );
      },
    );
  }
}