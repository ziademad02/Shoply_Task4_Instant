import 'package:flutter_test/flutter_test.dart';
import 'package:shoply/models/product_model.dart';

void main() {
  test('fromJson handles int price and missing brand', () {
    final product = ProductModel.fromJson({
      'id': 1,
      'title': 'Apple',
      'price': 2,
      'rating': 4.5,
      'stock': 0,
      'reviews': [{}, {}, {}],
    });

    expect(product.price, 2.0);
    expect(product.brand, 'Unknown');
    expect(product.reviewsCount, 3);
    expect(product.availabilityStatus, 'Out of Stock');
  });
}
