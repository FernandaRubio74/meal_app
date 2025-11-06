import 'package:flutter/material.dart';
import '../../domain/entities/category.dart';

class CategoryCard extends StatelessWidget {
  final Category category;
  final VoidCallback onTap;

  const CategoryCard({
    super.key,
    required this.category,
    required this.onTap,
  });

  IconData _getCategoryIcon(String categoryName) {
    switch (categoryName.toLowerCase()) {
      case 'beef':
        return Icons.kebab_dining;
      case 'chicken':
        return Icons.lunch_dining;
      case 'dessert':
        return Icons.cake;
      case 'lamb':
        return Icons.kebab_dining;
      case 'miscellaneous':
        return Icons.food_bank;
      case 'pasta':
        return Icons.ramen_dining;
      case 'pork':
        return Icons.kebab_dining;
      case 'seafood':
        return Icons.set_meal;
      case 'side':
        return Icons.rice_bowl;
      case 'starter':
        return Icons.tapas;
      case 'vegan':
        return Icons.eco;
      case 'vegetarian':
        return Icons.grass;
      case 'breakfast':
        return Icons.free_breakfast;
      case 'goat':
        return Icons.kebab_dining;
      default:
        return Icons.restaurant;
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFFEE6C2B).withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                _getCategoryIcon(category.strCategory),
                color: const Color(0xFFEE6C2B),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                category.strCategory,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: Colors.grey[400],
            ),
          ],
        ),
      ),
    );
  }
}