import '../constants/api_endpoints.dart';
import '../models/product_model.dart';
import '../services/dio_client.dart';

/// Repository responsible for fetching and transforming product data via DioClient.
class ProductRepository {
  final DioClient dioClient;

  const ProductRepository({required this.dioClient});

  /// Fetches the curated beauty, skincare & fragrance catalog from the remote API.
  Future<List<ProductModel>> fetchProducts() async {
    try {
      final response = await dioClient.get(
        ApiEndpoints.allProducts,
        queryParameters: {'limit': 24},
      );

      final data = response.data;
      List<dynamic> rawList = [];

      if (data is Map<String, dynamic> && data['products'] is List) {
        rawList = data['products'] as List<dynamic>;
      } else if (data is List) {
        rawList = data;
      } else {
        throw const ApiException(
          message: 'Invalid product data format received from server.',
        );
      }

      return rawList
          .whereType<Map<String, dynamic>>()
          .map(ProductModel.fromJson)
          .toList();
    } on ApiException {
      rethrow;
    } catch (e) {
      throw const ApiException(
        message: 'Failed to parse product catalog. Please try again ✨',
      );
    }
  }
}
