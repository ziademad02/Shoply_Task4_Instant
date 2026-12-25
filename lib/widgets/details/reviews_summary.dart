import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

class ReviewsSummary extends StatelessWidget {
  final double rating;
  final int reviewsCount;

  const ReviewsSummary({
    super.key,
    required this.rating,
    required this.reviewsCount,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.star_rounded, color: AppColors.star, size: 22),
        const SizedBox(width: 6),
        Text(
          rating.toStringAsFixed(1),
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(width: 6),
        Text(
          '($reviewsCount reviews)',
          style: const TextStyle(color: AppColors.textSecondary),
        ),
      ],
    );
  }
}
