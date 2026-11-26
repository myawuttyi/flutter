import 'package:equatable/equatable.dart';
import '../models/product_model.dart';

/// Base state holding shared UI filter and cart metadata across transitions.
abstract class ProductState extends Equatable {
  final String selectedCategory;
  final String searchQuery;
  final int cartCount;
  final List<String> categories;

  const ProductState({
    this.selectedCategory = 'All',
    this.searchQuery = '',
    this.cartCount = 2,
    this.categories = const [
      'All',
      'Beauty',
      'Fragrances',
      'Skin Care',
      'Groceries',
      'Furniture',
    ],
  });

  @override
  List<Object?> get props => [
        selectedCategory,
        searchQuery,
        cartCount,
        categories,
      ];
}

/// 1. Loading State (Displays aesthetic pink shimmer/loading indicator)
class ProductLoading extends ProductState {
  const ProductLoading({
    super.selectedCategory,
    super.searchQuery,
    super.cartCount,
    super.categories,
  });
}

/// 2. Loaded State (Displays 2-column aesthetic product grid)
class ProductLoaded extends ProductState {
  final List<ProductModel> products;

  const ProductLoaded({
    required this.products,
    super.selectedCategory,
    super.searchQuery,
    super.cartCount,
    super.categories,
  });

  @override
  List<Object?> get props => [
        products,
        selectedCategory,
        searchQuery,
        cartCount,
        categories,
      ];
}

/// 3. Empty State (Displays when search/category filter yields no items)
class ProductEmpty extends ProductState {
  final String message;

  const ProductEmpty({
    this.message = 'No lovely items matched your search ✨',
    super.selectedCategory,
    super.searchQuery,
    super.cartCount,
    super.categories,
  });

  @override
  List<Object?> get props => [
        message,
        selectedCategory,
        searchQuery,
        cartCount,
        categories,
      ];
}

/// 4. Error State (Displays error message with a Rose Pink Retry button)
class ProductError extends ProductState {
  final String message;

  const ProductError({
    required this.message,
    super.selectedCategory,
    super.searchQuery,
    super.cartCount,
    super.categories,
  });

  @override
  List<Object?> get props => [
        message,
        selectedCategory,
        searchQuery,
        cartCount,
        categories,
      ];
}
