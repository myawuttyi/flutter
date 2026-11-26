import 'package:equatable/equatable.dart';

/// Null-safe, JSON-serializable Product data model.
class ProductModel extends Equatable {
  final int id;
  final String title;
  final String description;
  final double price;
  final String category;
  final String imageUrl;
  final double rating;
  final String brand;
  final bool isFavorite;

  const ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.category,
    required this.imageUrl,
    this.rating = 4.8,
    this.brand = 'Bloom Beauty',
    this.isFavorite = false,
  });

  /// Parses JSON safely from either DummyJSON or FakeStore API payloads.
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final dynamic rawImages = json['images'];
    String resolvedImage = '';

    if (json['thumbnail'] != null && json['thumbnail'].toString().isNotEmpty) {
      resolvedImage = json['thumbnail'].toString();
    } else if (json['image'] != null && json['image'].toString().isNotEmpty) {
      resolvedImage = json['image'].toString();
    } else if (rawImages is List && rawImages.isNotEmpty) {
      resolvedImage = rawImages.first.toString();
    }

    final dynamic rawRating = json['rating'];
    double parsedRating = 4.8;
    if (rawRating is num) {
      parsedRating = rawRating.toDouble();
    } else if (rawRating is Map<String, dynamic> && rawRating['rate'] is num) {
      parsedRating = (rawRating['rate'] as num).toDouble();
    }

    return ProductModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      title: (json['title'] as String?)?.trim() ?? 'Velvet Rose Elixir',
      description: (json['description'] as String?)?.trim() ??
          'A luxurious botanical formula crafted to give your skin a radiant, petal-soft glow all day long.',
      price: (json['price'] as num?)?.toDouble() ?? 24.0,
      category: _formatCategory((json['category'] as String?) ?? 'Beauty'),
      imageUrl: resolvedImage,
      rating: parsedRating,
      brand: (json['brand'] as String?)?.trim() ?? 'Maison Rosé',
      isFavorite: (json['isFavorite'] as bool?) ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'price': price,
      'category': category,
      'thumbnail': imageUrl,
      'rating': rating,
      'brand': brand,
      'isFavorite': isFavorite,
    };
  }

  ProductModel copyWith({
    int? id,
    String? title,
    String? description,
    double? price,
    String? category,
    String? imageUrl,
    double? rating,
    String? brand,
    bool? isFavorite,
  }) {
    return ProductModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      price: price ?? this.price,
      category: category ?? this.category,
      imageUrl: imageUrl ?? this.imageUrl,
      rating: rating ?? this.rating,
      brand: brand ?? this.brand,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  static String _formatCategory(String raw) {
    if (raw.isEmpty) return 'Beauty';
    final cleaned = raw.replaceAll('-', ' ').replaceAll('_', ' ').trim();
    return cleaned
        .split(' ')
        .map((word) => word.isEmpty
            ? ''
            : '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}')
        .join(' ');
  }

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        price,
        category,
        imageUrl,
        rating,
        brand,
        isFavorite,
      ];
}
