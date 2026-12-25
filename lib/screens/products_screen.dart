import 'package:flutter/material.dart';

import '../models/product_model.dart';
import '../services/api_service.dart';
import '../widgets/common/message_view.dart';
import '../widgets/products/products_grid.dart';
import '../widgets/products/products_header.dart';
import '../widgets/products/search_field.dart';
import 'product_details_screen.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  final _apiService = ApiService();
  final _searchFocus = FocusNode();

  late Future<List<ProductModel>> _productsFuture;
  String _query = '';

  @override
  void initState() {
    super.initState();
    // Requested once here, not on every rebuild.
    _productsFuture = _apiService.getProducts();
  }

  @override
  void dispose() {
    _searchFocus.dispose();
    super.dispose();
  }

  void _retry() {
    setState(() {
      _productsFuture = _apiService.getProducts();
    });
  }
  List<ProductModel> _filter(List<ProductModel> products) {
    final query = _query.trim().toLowerCase();
    if (query.isEmpty) return products;

    return products
        .where((product) => product.title.toLowerCase().contains(query))
        .toList();
  }

  void _openDetails(ProductModel product) {
    _searchFocus.unfocus();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductDetailsScreen(product: product),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            ProductsHeader(onSearchTap: _searchFocus.requestFocus),
            SearchField(
              focusNode: _searchFocus,
              onChanged: (value) => setState(() => _query = value),
            ),
            Expanded(child: _buildProducts()),
          ],
        ),
      ),
    );
  }

  Widget _buildProducts() {
    return FutureBuilder<List<ProductModel>>(
      future: _productsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return MessageView(
            icon: Icons.wifi_off_rounded,
            message: 'Could not load products.\nCheck your connection.',
            onRetry: _retry,
          );
        }

        final products = _filter(snapshot.data ?? []);

        if (products.isEmpty) {
          return const MessageView(
            icon: Icons.search_off_rounded,
            message: 'No products found',
          );
        }

        return ProductsGrid(
          products: products,
          onProductTap: _openDetails,
        );
      },
    );
  }
}
