import 'package:flutter_test/flutter_test.dart';
import 'package:bloom_boutique/main.dart';
import 'package:bloom_boutique/repositories/product_repository.dart';
import 'package:bloom_boutique/services/dio_client.dart';

void main() {
  testWidgets('Bloom Boutique app smoke test', (WidgetTester tester) async {
    final dioClient = DioClient();
    final repository = ProductRepository(dioClient: dioClient);

    await tester.pumpWidget(
      BloomBoutiqueApp(productRepository: repository),
    );

    expect(find.text('Hello, Beautiful ✨'), findsOneWidget);
  });
}
