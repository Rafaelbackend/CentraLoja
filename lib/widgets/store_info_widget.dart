import 'package:flutter/material.dart';
import '../models/store.dart';
import '../theme/app_theme.dart';

const _categoryEmoji = {
  'Alimentação': '🍕',
  'Moda': '👗',
  'Serviços': '🔧',
  'Beleza': '💄',
  'Tecnologia': '💻',
  'Casa': '🏠',
};

class StoreInfoWidget extends StatelessWidget {
  final Store store;

  const StoreInfoWidget({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    final emoji = _categoryEmoji[store.category] ?? '🏪';

    return Row(
      children: [
        Text(emoji, style: const TextStyle(fontSize: 28)),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              store.name,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary,
                height: 1.2,
              ),
            ),
            Text(
              store.category,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
