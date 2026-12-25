import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'screens/products_screen.dart';

void main() {
  runApp(const ShoplyApp());
}

class ShoplyApp extends StatelessWidget {
  const ShoplyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shoply',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: const ProductsScreen(),
    );
  }
}
