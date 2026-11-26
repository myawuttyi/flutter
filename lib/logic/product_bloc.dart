import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/product_model.dart';
import '../repositories/product_repository.dart';
import '../services/dio_client.dart';
import 'product_event.dart';
import 'product_state.dart';

/// BLoC managing product catalog loading, category filtering, searching,
/// favorites toggling, and cart badge counter.
class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRepository repository;

  List<ProductModel> _allProducts = [];
  List<String> _availableCategories = const [
    'All',
    'Beauty',
    'Fragrances',
    'Skin Care',
  ];
  String _selectedCategory = 'All';
  String _searchQuery = '';
  int _cartCount = 2;

  ProductBloc({required this.repository}) : super(const ProductLoading()) {
    on<LoadProductsEvent>(_onLoadProducts);
    on<SelectCategoryEvent>(_onSelectCategory);
    on<SearchProductsEvent>(_onSearchProducts);
    on<ToggleFavoriteEvent>(_onToggleFavorite);
    on<AddToCartEvent>(_onAddToCart);
  }

  Future<void> _onLoadProducts(
    LoadProductsEvent event,
    Emitter<ProductState> emit,
  ) async {
    emit(
      ProductLoading(
        selectedCategory: _selectedCategory,
        searchQuery: _searchQuery,
        cartCount: _cartCount,
        categories: _availableCategories,
      ),
    );

    try {
      final fetched = await repository.fetchProducts();
      _allProducts = fetched;

      // Dynamically derive unique categories while keeping 'All' first
      final dynamicCategories = <String>{'All'};
      for (final item in _allProducts) {
        if (item.category.isNotEmpty) {
          dynamicCategories.add(item.category);
        }
      }
      _availableCategories = dynamicCategories.toList();

      _emitFilteredOrEmpty(emit);
    } on ApiException catch (e) {
      emit(
        ProductError(
          message: e.message,
          selectedCategory: _selectedCategory,
          searchQuery: _searchQuery,
          cartCount: _cartCount,
          categories: _availableCategories,
        ),
      );
    } catch (_) {
      emit(
        ProductError(
          message: 'Unable to load products right now. Please try again 🌸',
          selectedCategory: _selectedCategory,
          searchQuery: _searchQuery,
          cartCount: _cartCount,
          categories: _availableCategories,
        ),
      );
    }
  }

  void _onSelectCategory(
    SelectCategoryEvent event,
    Emitter<ProductState> emit,
  ) {
    _selectedCategory = event.category;
    if (_allProducts.isEmpty && state is ProductError) {
      add(const LoadProductsEvent());
      return;
    }
    _emitFilteredOrEmpty(emit);
  }

  void _onSearchProducts(
    SearchProductsEvent event,
    Emitter<ProductState> emit,
  ) {
    _searchQuery = event.query.trim();
    if (_allProducts.isEmpty && state is ProductError) {
      return;
    }
    _emitFilteredOrEmpty(emit);
  }

  void _onToggleFavorite(
    ToggleFavoriteEvent event,
    Emitter<ProductState> emit,
  ) {
    _allProducts = _allProducts.map((product) {
      if (product.id == event.productId) {
        return product.copyWith(isFavorite: !product.isFavorite);
      }
      return product;
    }).toList();

    _emitFilteredOrEmpty(emit);
  }

  void _onAddToCart(
    AddToCartEvent event,
    Emitter<ProductState> emit,
  ) {
    _cartCount += 1;
    _emitFilteredOrEmpty(emit);
  }

  void _emitFilteredOrEmpty(Emitter<ProductState> emit) {
    final filtered = _allProducts.where((product) {
      final matchesCategory = _selectedCategory == 'All' ||
          product.category.toLowerCase() == _selectedCategory.toLowerCase();

      final query = _searchQuery.toLowerCase();
      final matchesQuery = query.isEmpty ||
          product.title.toLowerCase().contains(query) ||
          product.brand.toLowerCase().contains(query) ||
          product.category.toLowerCase().contains(query);

      return matchesCategory && matchesQuery;
    }).toList();

    if (filtered.isEmpty) {
      final emptyMsg = _searchQuery.isNotEmpty
          ? 'No products found for "$_searchQuery" in $_selectedCategory ✨'
          : 'No items available in $_selectedCategory right now 🌸';

      emit(
        ProductEmpty(
          message: emptyMsg,
          selectedCategory: _selectedCategory,
          searchQuery: _searchQuery,
          cartCount: _cartCount,
          categories: _availableCategories,
        ),
      );
    } else {
      emit(
        ProductLoaded(
          products: filtered,
          selectedCategory: _selectedCategory,
          searchQuery: _searchQuery,
          cartCount: _cartCount,
          categories: _availableCategories,
        ),
      );
    }
  }
}
