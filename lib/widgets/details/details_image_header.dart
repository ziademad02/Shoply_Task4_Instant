import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../common/circle_icon_button.dart';
import '../common/product_image.dart';
import 'favorite_button.dart';

class DetailsImageHeader extends StatelessWidget {
  final String imageUrl;

  const DetailsImageHeader({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;
    final height = MediaQuery.of(context).size.height * 0.45;

    return Container(
      height: height,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF4C3F91), AppColors.card],
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: Padding(
              padding: EdgeInsets.fromLTRB(24, topPadding + 40, 24, 16),
              child: ProductImage(url: imageUrl),
            ),
          ),
          Positioned(
            top: topPadding + 8,
            left: 16,
            right: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CircleIconButton(
                  icon: Icons.arrow_back,
                  onPressed: () => Navigator.pop(context),
                ),
                const FavoriteButton(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
