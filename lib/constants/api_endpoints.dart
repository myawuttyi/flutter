/// Centralized API configuration and endpoint paths.
class ApiEndpoints {
  ApiEndpoints._();

  static const String baseUrl = 'https://dummyjson.com';

  // Endpoints
  static const String allProducts = '/products';
  static const String beautyProducts = '/products/category/beauty';
  static const String fragrancesProducts = '/products/category/fragrances';
  static const String skinCareProducts = '/products/category/skin-care';

  // Timeouts
  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);
}
