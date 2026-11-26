import 'package:equatable/equatable.dart';
import '../models/product_model.dart';

/// Base class for all Product BLoC events.
abstract class ProductEvent extends Equatable {
  const ProductEvent();

  @override
  List<Object?> get props => [];
}

/// Triggered on app start or when the user taps Retry / Pull-to-refresh.
class LoadProductsEvent extends ProductEvent {
  const LoadProductsEvent();
}

/// Triggered when the user selects a horizontal category chip.
class SelectCategoryEvent extends ProductEvent {
  final String category;

  const SelectCategoryEvent(this.category);

  @override
  List<Object?> get props => [category];
}

/// Triggered when the user types in the pill-shaped search bar.
class SearchProductsEvent extends ProductEvent {
  final String query;

  const SearchProductsEvent(this.query);

  @override
  List<Object?> get props => [query];
}

/// Triggered when the user taps the frosted heart icon on a product card.
class ToggleFavoriteEvent extends ProductEvent {
  final int productId;

  const ToggleFavoriteEvent(this.productId);

  @override
  List<Object?> get props => [productId];
}

/// Triggered when the user taps the "+" button or "Add to Bag" in the quick view.
class AddToCartEvent extends ProductEvent {
  final ProductModel product;

  const AddToCartEvent(this.product);

  @override
  List<Object?> get props => [product];
}
