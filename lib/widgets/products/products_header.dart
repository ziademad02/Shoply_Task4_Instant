import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../common/circle_icon_button.dart';

class ProductsHeader extends StatelessWidget {
  final VoidCallback onSearchTap;

  const ProductsHeader({super.key, required this.onSearchTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      child: Row(
        children: [
          const Icon(
            Icons.shopping_bag_rounded,
            color: AppColors.primary,
            size: 40,
          ),
          const SizedBox(width: 12),
          const Text(
            'Shoply',
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
          const Spacer(),
          CircleIconButton(icon: Icons.search, onPressed: onSearchTap),
        ],
      ),
    );
  }
}
