import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../constants/app_colors.dart';
import '../../logic/product_bloc.dart';
import '../../logic/product_event.dart';
import '../../logic/product_state.dart';
import '../../models/product_model.dart';
import '../widgets/product_card.dart';

/// Main feminine & aesthetic boutique home screen connected exclusively via BLoC.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showAddedSnackBar(BuildContext context, ProductModel product) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.textPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          duration: const Duration(seconds: 2),
          content: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  color: AppColors.primaryRose,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_rounded,
                  color: Colors.white,
                  size: 16,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Added "${product.title}" to your beauty bag ✨',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundBlush,
      body: SafeArea(
        child: BlocBuilder<ProductBloc, ProductState>(
          builder: (context, state) {
            return RefreshIndicator(
              color: AppColors.primaryRose,
              backgroundColor: AppColors.cardSurface,
              onRefresh: () async {
                context.read<ProductBloc>().add(const LoadProductsEvent());
              },
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(
                  parent: BouncingScrollPhysics(),
                ),
                slivers: [
                  // 1. Custom Greeting AppBar
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppColors.screenPadding,
                        16,
                        AppColors.screenPadding,
                        12,
                      ),
                      child: _buildGreetingAppBar(context, state.cartCount),
                    ),
                  ),

                  // 2. Pill-Shaped Search Bar
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppColors.screenPadding,
                        vertical: 6,
                      ),
                      child: _buildPillSearchBar(context, state.searchQuery),
                    ),
                  ),

                  // 3. Aesthetic Promo Banner
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppColors.screenPadding,
                        14,
                        AppColors.screenPadding,
                        18,
                      ),
                      child: _buildAestheticPromoBanner(context),
                    ),
                  ),

                  // 4. Horizontal Category Chips
                  SliverToBoxAdapter(
                    child: _buildCategoryChipsBar(
                      context,
                      categories: state.categories,
                      selectedCategory: state.selectedCategory,
                    ),
                  ),

                  // Section Header
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppColors.screenPadding,
                        18,
                        AppColors.screenPadding,
                        12,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            state.selectedCategory == 'All'
                                ? 'Curated For You ✨'
                                : '${state.selectedCategory} Picks 🌸',
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.3,
                            ),
                          ),
                          if (state is ProductLoaded)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.badgeRoseLight,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Text(
                                '${state.products.length} darlings',
                                style: const TextStyle(
                                  color: AppColors.primaryRose,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),

                  // 5. Dynamic 4-State BLoC Body (Loading, Loaded, Empty, Error)
                  _buildProductStateSliver(context, state),

                  const SliverToBoxAdapter(
                    child: SizedBox(height: 28),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  /// 1. Custom Greeting AppBar ("Hello, Beautiful ✨" on left, Notification & Cart Badge on right)
  Widget _buildGreetingAppBar(BuildContext context, int cartCount) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'BLOOM BOUTIQUE 🌸',
              style: TextStyle(
                color: AppColors.primaryRose,
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.2,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'Hello, Beautiful ✨',
              style: TextStyle(
                color: AppColors.textPrimary, // Deep Plum (#1E1B4B)
                fontSize: 24,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),
        Row(
          children: [
            // Notification Bell Icon with Soft Petal Border
            _AppBarCircleButton(
              icon: Icons.notifications_none_rounded,
              badgeDot: true,
              onTap: () {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      behavior: SnackBarBehavior.floating,
                      backgroundColor: AppColors.primaryRose,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      content: const Text(
                        '✨ New Rose Quartz Serum just dropped!',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  );
              },
            ),
            const SizedBox(width: 10),
            // Shopping Bag Icon with Rose Pink Badge Count
            _AppBarCircleButton(
              icon: Icons.shopping_bag_outlined,
              badgeCount: cartCount,
              onTap: () {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      behavior: SnackBarBehavior.floating,
                      backgroundColor: AppColors.textPrimary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      content: Text(
                        '🛍️ You have $cartCount lovely items in your bag!',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  );
              },
            ),
          ],
        ),
      ],
    );
  }

  /// 2. Pill-Shaped Search Bar (`BorderRadius.circular(30)` + Diffused Pink Shadow)
  Widget _buildPillSearchBar(BuildContext context, String currentQuery) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardSurface,
        borderRadius: BorderRadius.circular(AppColors.searchBarRadius), // 30px
        border: Border.all(
          color: AppColors.cardBorder, // #FBCFE8
          width: 1.2,
        ),
        boxShadow: const [
          BoxShadow(
            color: AppColors.diffusedPinkShadow, // Color(0x1AEC4899)
            blurRadius: 18,
            spreadRadius: 1,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (value) {
          context.read<ProductBloc>().add(SearchProductsEvent(value));
        },
        style: const TextStyle(
          color: AppColors.textPrimary,
          fontSize: 14.5,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: 'Search lip gloss, blush, fragrances...',
          hintStyle: const TextStyle(
            color: AppColors.textHint,
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
          prefixIcon: const Padding(
            padding: EdgeInsets.only(left: 16, right: 10),
            child: Icon(
              Icons.search_rounded,
              color: AppColors.primaryRose,
              size: 22,
            ),
          ),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 44,
            minHeight: 44,
          ),
          suffixIcon: currentQuery.isNotEmpty
              ? IconButton(
                  icon: const Icon(
                    Icons.close_rounded,
                    color: AppColors.textSecondary,
                    size: 19,
                  ),
                  onPressed: () {
                    _searchController.clear();
                    context
                        .read<ProductBloc>()
                        .add(const SearchProductsEvent(''));
                  },
                )
              : Container(
                  margin: const EdgeInsets.all(7),
                  width: 34,
                  height: 34,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.softPinkSurface,
                  ),
                  child: const Icon(
                    Icons.tune_rounded,
                    color: AppColors.primaryRose,
                    size: 17,
                  ),
                ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 14,
          ),
        ),
      ),
    );
  }

  /// 3. Aesthetic Promo Banner (Rose-to-Lavender Gradient + BorderRadius.circular(22))
  Widget _buildAestheticPromoBanner(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: AppColors.promoBannerGradient, // #EC4899 -> #A855F7
        borderRadius: BorderRadius.circular(AppColors.bannerRadius), // 22px
        boxShadow: const [
          BoxShadow(
            color: AppColors.deeperPinkShadow,
            blurRadius: 22,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Decorative Soft Translucent Circles
          Positioned(
            right: -25,
            top: -25,
            child: Container(
              width: 130,
              height: 130,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.14),
              ),
            ),
          ),
          Positioned(
            right: 40,
            bottom: -35,
            child: Container(
              width: 105,
              height: 105,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.10),
              ),
            ),
          ),
          Positioned(
            right: 18,
            top: 22,
            child: Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.18),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.35),
                  width: 1.2,
                ),
              ),
              child: const Center(
                child: Text(
                  '🌸',
                  style: TextStyle(fontSize: 32),
                ),
              ),
            ),
          ),

          // Typography & CTA Content
          Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.22),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.4),
                      width: 0.8,
                    ),
                  ),
                  child: const Text(
                    'LIMITED GLOW EDITION ✨',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.9,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Petal-Soft Glow\n& Velvet Rituals',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    height: 1.2,
                    letterSpacing: -0.4,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Enjoy 35% OFF luxury skincare & fragrances',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.92),
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 16),
                GestureDetector(
                  onTap: () {
                    context
                        .read<ProductBloc>()
                        .add(const SelectCategoryEvent('Beauty'));
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 9,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.08),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Shop Glow Edit',
                          style: TextStyle(
                            color: AppColors.primaryRose,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(width: 5),
                        Icon(
                          Icons.arrow_forward_rounded,
                          size: 15,
                          color: AppColors.primaryRose,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 4. Horizontal Category Chips (Selected chip filled with Rose Pink #EC4899)
  Widget _buildCategoryChipsBar(
    BuildContext context, {
    required List<String> categories,
    required String selectedCategory,
  }) {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: AppColors.screenPadding),
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected =
              category.toLowerCase() == selectedCategory.toLowerCase();

          return GestureDetector(
            onTap: () {
              context.read<ProductBloc>().add(SelectCategoryEvent(category));
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primaryRose // #EC4899
                    : AppColors.cardSurface, // #FFFFFF
                borderRadius: BorderRadius.circular(25),
                border: Border.all(
                  color: isSelected
                      ? AppColors.primaryRose
                      : AppColors.cardBorder, // #FBCFE8
                  width: 1.3,
                ),
                boxShadow: [
                  if (isSelected)
                    const BoxShadow(
                      color: AppColors.deeperPinkShadow,
                      blurRadius: 12,
                      offset: Offset(0, 4),
                    )
                  else
                    const BoxShadow(
                      color: AppColors.diffusedPinkShadow,
                      blurRadius: 6,
                      offset: Offset(0, 2),
                    ),
                ],
              ),
              child: Center(
                child: Text(
                  _decorateCategoryLabel(category),
                  style: TextStyle(
                    color: isSelected
                        ? Colors.white
                        : AppColors.textPrimary, // Deep Plum (#1E1B4B)
                    fontSize: 13,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  String _decorateCategoryLabel(String category) {
    switch (category.toLowerCase()) {
      case 'all':
        return 'All ✨';
      case 'beauty':
        return 'Beauty 💄';
      case 'fragrances':
        return 'Fragrances 🌸';
      case 'skin care':
        return 'Skin Care 🧴';
      case 'furniture':
        return 'Vanity & Decor 🪞';
      case 'groceries':
        return 'Wellness Treats 🍓';
      default:
        return '$category 🎀';
    }
  }

  /// 5. Connects all 4 BLoC states: Loading, Loaded (2-Column GridView.builder), Empty, Error
  Widget _buildProductStateSliver(BuildContext context, ProductState state) {
    // STATE 1: LOADING
    if (state is ProductLoading) {
      return SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: AppColors.screenPadding),
        sliver: SliverGrid(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 0.68,
          ),
          delegate: SliverChildBuilderDelegate(
            (context, index) => const _ShimmerSkeletonCard(),
            childCount: 6,
          ),
        ),
      );
    }

    // STATE 2: LOADED (2-Column Aesthetic Product Grid via GridView.builder)
    if (state is ProductLoaded) {
      return SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppColors.screenPadding,
          ),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: state.products.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.68,
            ),
            itemBuilder: (context, index) {
              final product = state.products[index];
              return ProductCard(
                product: product,
                onFavoriteToggle: () {
                  context
                      .read<ProductBloc>()
                      .add(ToggleFavoriteEvent(product.id));
                },
                onAddToCart: () {
                  context.read<ProductBloc>().add(AddToCartEvent(product));
                  _showAddedSnackBar(context, product);
                },
              );
            },
          ),
        ),
      );
    }

    // STATE 3: EMPTY
    if (state is ProductEmpty) {
      return SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppColors.screenPadding,
            vertical: 28,
          ),
          child: Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: AppColors.cardSurface,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.cardBorder, width: 1.3),
              boxShadow: const [
                BoxShadow(
                  color: AppColors.diffusedPinkShadow,
                  blurRadius: 18,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              children: [
                Container(
                  width: 68,
                  height: 68,
                  decoration: const BoxDecoration(
                    color: AppColors.softPinkSurface,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.auto_awesome_outlined,
                    color: AppColors.primaryRose,
                    size: 32,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'No Matches Found',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  state.message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13.5,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: () {
                    _searchController.clear();
                    context
                        .read<ProductBloc>()
                        .add(const SelectCategoryEvent('All'));
                    context
                        .read<ProductBloc>()
                        .add(const SearchProductsEvent(''));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryRose,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 22,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  icon: const Icon(Icons.refresh_rounded, size: 18),
                  label: const Text(
                    'Show All Darlings ✨',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    // STATE 4: ERROR (Includes Retry Button)
    if (state is ProductError) {
      return SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppColors.screenPadding,
            vertical: 28,
          ),
          child: Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: AppColors.cardSurface,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.cardBorder, width: 1.3),
              boxShadow: const [
                BoxShadow(
                  color: AppColors.diffusedPinkShadow,
                  blurRadius: 18,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              children: [
                Container(
                  width: 68,
                  height: 68,
                  decoration: const BoxDecoration(
                    color: AppColors.badgeRoseLight,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.cloud_off_rounded,
                    color: AppColors.primaryRose,
                    size: 32,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Oops, A Little Glitch 🌸',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  state.message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13.5,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: () {
                    context.read<ProductBloc>().add(const LoadProductsEvent());
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryRose,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 26,
                      vertical: 13,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  icon: const Icon(Icons.replay_rounded, size: 18),
                  label: const Text(
                    'Retry ✨',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return const SliverToBoxAdapter(child: SizedBox.shrink());
  }
}

/// Circular AppBar button with optional notification dot or Rose Pink count badge.
class _AppBarCircleButton extends StatelessWidget {
  final IconData icon;
  final int? badgeCount;
  final bool badgeDot;
  final VoidCallback onTap;

  const _AppBarCircleButton({
    required this.icon,
    required this.onTap,
    this.badgeCount,
    this.badgeDot = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.cardSurface,
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.cardBorder,
                width: 1.3,
              ),
              boxShadow: const [
                BoxShadow(
                  color: AppColors.diffusedPinkShadow,
                  blurRadius: 12,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Icon(
              icon,
              color: AppColors.textPrimary,
              size: 22,
            ),
          ),
          if (badgeDot)
            Positioned(
              top: 10,
              right: 11,
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: AppColors.primaryRose,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 1.5),
                ),
              ),
            ),
          if (badgeCount != null && badgeCount! > 0)
            Positioned(
              top: -3,
              right: -3,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  gradient: AppColors.promoBannerGradient,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white, width: 1.5),
                ),
                child: Text(
                  '$badgeCount',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Aesthetic pulsing blush-pink shimmer skeleton card shown during ProductLoading state.
class _ShimmerSkeletonCard extends StatefulWidget {
  const _ShimmerSkeletonCard();

  @override
  State<_ShimmerSkeletonCard> createState() => _ShimmerSkeletonCardState();
}

class _ShimmerSkeletonCardState extends State<_ShimmerSkeletonCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final opacity = 0.45 + (_controller.value * 0.45);
        return Opacity(
          opacity: opacity,
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.cardSurface,
              borderRadius: BorderRadius.circular(AppColors.cardRadius),
              border: Border.all(color: AppColors.cardBorder, width: 1.2),
              boxShadow: const [
                BoxShadow(
                  color: AppColors.diffusedPinkShadow,
                  blurRadius: 14,
                  offset: Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.softPinkSurface,
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 55,
                        height: 9,
                        decoration: BoxDecoration(
                          color: AppColors.badgeRoseLight,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        width: double.infinity,
                        height: 13,
                        decoration: BoxDecoration(
                          color: AppColors.softPinkSurface,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: 60,
                            height: 16,
                            decoration: BoxDecoration(
                              color: AppColors.badgeRoseLight,
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          Container(
                            width: 32,
                            height: 32,
                            decoration: const BoxDecoration(
                              color: AppColors.badgeRoseLight,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
