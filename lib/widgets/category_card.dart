import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {
  final String category;
  final VoidCallback onTap;

  const CategoryCard({
    super.key,
    required this.category,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final categoryData = _getCategoryData(category);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100,
        margin: const EdgeInsets.only(right: 16),
        child: Column(
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: categoryData['color'],
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: categoryData['color'].withOpacity(0.3),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  categoryData['icon'],
                  style: const TextStyle(
                    fontSize: 32,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              categoryData['name'],
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Map<String, dynamic> _getCategoryData(String category) {
    switch (category) {
      case 'electronics':
        return {
          'name': 'Elektronik',
          'icon': '💻',
          'color': const Color(0xFF2196F3),
        };
      case 'fashion':
        return {
          'name': 'Fashion',
          'icon': '👕',
          'color': const Color(0xFF4CAF50),
        };
      case 'home':
        return {
          'name': 'Rumah',
          'icon': '🏠',
          'color': const Color(0xFFFF9800),
        };
      case 'accessories':
        return {
          'name': 'Aksesoris',
          'icon': '⌚',
          'color': const Color(0xFF9C27B0),
        };
      case 'sports':
        return {
          'name': 'Sports',
          'icon': '⚽',
          'color': const Color(0xFFF44336),
        };
      case 'health':
        return {
          'name': 'Kesehatan',
          'icon': '💊',
          'color': const Color(0xFF00BCD4),
        };
      default:
        return {
          'name': 'Lainnya',
          'icon': '📦',
          'color': const Color(0xFF607D8B),
        };
    }
  }
}
