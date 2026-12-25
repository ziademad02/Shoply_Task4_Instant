import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/constants/app_colors.dart';
import '../models/product_model.dart';
import '../widgets/common/price_text.dart';
import '../widgets/details/details_image_header.dart';
import '../widgets/details/info_row.dart';
import '../widgets/details/reviews_summary.dart';

class ProductDetailsScreen extends StatelessWidget {
  final ProductModel product;

  const ProductDetailsScreen({super.key, required this.product});

  Color get _stockColor {
    if (product.stock == 0) return AppColors.error;
    if (product.availabilityStatus == 'Low Stock') return AppColors.warning;
    return AppColors.success;
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DetailsImageHeader(imageUrl: product.mainImage),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.title,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ReviewsSummary(
                      rating: product.rating,
                      reviewsCount: product.reviewsCount,
                    ),
                    const SizedBox(height: 6),
                    PriceText(price: product.price, fontSize: 32),
                    const Divider(height: 32, color: AppColors.divider),
                    InfoRow(
                      icon: Icons.sell,
                      label: 'Brand:',
                      value: product.brand,
                    ),
                    const SizedBox(height: 12),
                    InfoRow(
                      icon: Icons.inventory_2,
                      label: 'Stock:',
                      value: product.availabilityStatus,
                      valueColor: _stockColor,
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Description',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      product.description,
                      style: const TextStyle(
                        fontSize: 15,
                        height: 1.5,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
