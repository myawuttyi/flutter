import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'constants/app_colors.dart';
import 'constants/app_theme.dart';
import 'logic/product_bloc.dart';
import 'logic/product_event.dart';
import 'repositories/product_repository.dart';
import 'services/dio_client.dart';
import 'ui/screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: AppColors.backgroundBlush,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  // Dependency Injection: DioClient -> ProductRepository
  final dioClient = DioClient();
  final productRepository = ProductRepository(dioClient: dioClient);

  runApp(
    BloomBoutiqueApp(productRepository: productRepository),
  );
}

class BloomBoutiqueApp extends StatelessWidget {
  final ProductRepository productRepository;

  const BloomBoutiqueApp({
    super.key,
    required this.productRepository,
  });

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<ProductRepository>.value(
      value: productRepository,
      child: BlocProvider<ProductBloc>(
        // Inject Repository and dispatch initial LoadProductsEvent immediately
        create: (context) => ProductBloc(
          repository: context.read<ProductRepository>(),
        )..add(const LoadProductsEvent()),
        child: MaterialApp(
          title: 'Bloom Boutique ✨',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          home: const HomeScreen(),
        ),
      ),
    );
  }
}
