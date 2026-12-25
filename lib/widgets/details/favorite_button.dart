import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../common/circle_icon_button.dart';

class FavoriteButton extends StatefulWidget {
  const FavoriteButton({super.key});

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton> {
  bool _isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return CircleIconButton(
      icon: _isFavorite ? Icons.favorite : Icons.favorite_border,
      iconColor: _isFavorite ? AppColors.primary : AppColors.textPrimary,
      onPressed: () => setState(() => _isFavorite = !_isFavorite),
    );
  }
}
