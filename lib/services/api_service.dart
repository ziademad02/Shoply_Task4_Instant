import 'dart:convert';

import 'package:http/http.dart' as http;

import '../core/constants/api_constants.dart';
import '../models/product_model.dart';

class ApiService {
  Future<List<ProductModel>> getProducts() async {
    final uri = Uri.https(
      ApiConstants.host,
      ApiConstants.productsPath,
      ApiConstants.productsQuery,
    );

    final response = await http.get(uri).timeout(const Duration(seconds: 15));

    if (response.statusCode != 200) {
      throw Exception('Failed to load products (${response.statusCode})');
    }

    final data = jsonDecode(utf8.decode(response.bodyBytes))
        as Map<String, dynamic>;

    return (data['products'] as List)
        .map((item) => ProductModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
