import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

class PriceText extends StatelessWidget {
  final double price;
  final double fontSize;

  const PriceText({super.key, required this.price, this.fontSize = 18});

  @override
  Widget build(BuildContext context) {
    return Text(
      '\$${price.toStringAsFixed(2)}',
      style: TextStyle(
        color: AppColors.primary,
        fontSize: fontSize,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
