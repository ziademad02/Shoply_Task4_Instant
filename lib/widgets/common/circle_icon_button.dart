import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

class CircleIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final Color iconColor;

  const CircleIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.iconColor = AppColors.textPrimary,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      icon: Icon(icon, color: iconColor),
      style: IconButton.styleFrom(
        backgroundColor: AppColors.surface,
        fixedSize: const Size(44, 44),
      ),
    );
  }
}
