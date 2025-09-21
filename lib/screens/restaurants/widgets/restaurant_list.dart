import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../generated/l10n.dart';

class RestaurantList extends StatelessWidget {
  final String selectedCuisine;
  final String selectedPriceRange;
  final double selectedRating;

  const RestaurantList({
    super.key,
    required this.selectedCuisine,
    required this.selectedPriceRange,
    required this.selectedRating,
  });

  @override
  Widget build(BuildContext context) {
    final filteredRestaurants = _getFilteredRestaurants();

    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).allRestaurants,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.textColor,
            ),
          ),
          const SizedBox(height: 16),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filteredRestaurants.length,
            itemBuilder: (context, index) {
              final restaurant = filteredRestaurants[index];
              return _buildRestaurantCard(context, restaurant);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildRestaurantCard(BuildContext context, Map<String, dynamic> restaurant) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                gradient: LinearGradient(
                  colors: [AppTheme.primaryColor.withOpacity(0.7), AppTheme.accentColor.withOpacity(0.7)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: const Icon(
                Icons.restaurant,
                color: Colors.white,
                size: 32,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    restaurant['name'],
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    restaurant['cuisine'],
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.textColor.withOpacity(0.7),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Row(
                        children: List.generate(5, (index) {
                          return Icon(
                            index < restaurant['rating'].floor()
                                ? Icons.star
                                : Icons.star_border,
                            color: Colors.amber,
                            size: 16,
                          );
                        }),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        restaurant['rating'].toString(),
                        style: const TextStyle(fontSize: 14),
                      ),
                      const Spacer(),
                      Text(
                        restaurant['priceRange'],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        size: 16,
                        color: AppTheme.textColor.withOpacity(0.6),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${restaurant['distance']} km',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppTheme.textColor.withOpacity(0.6),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Icon(
                        Icons.access_time,
                        size: 16,
                        color: AppTheme.textColor.withOpacity(0.6),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        restaurant['openUntil'],
                        style: TextStyle(
                          fontSize: 12,
                          color: AppTheme.textColor.withOpacity(0.6),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Map<String, dynamic>> _getFilteredRestaurants() {
    return _allRestaurants.where((restaurant) {
      if (selectedCuisine != 'all' && restaurant['cuisine'].toLowerCase() != selectedCuisine) {
        return false;
      }
      if (selectedPriceRange != 'all') {
        final priceMap = {'budget': '€', 'mid': '€€', 'expensive': '€€€'};
        if (restaurant['priceRange'] != priceMap[selectedPriceRange]) {
          return false;
        }
      }
      if (selectedRating > 0 && restaurant['rating'] < selectedRating) {
        return false;
      }
      return true;
    }).toList();
  }

  static final List<Map<String, dynamic>> _allRestaurants = [
    {
      'name': 'Le Grand Café',
      'cuisine': 'French',
      'rating': 4.5,
      'priceRange': '€€€',
      'distance': 0.8,
      'openUntil': '23:00',
    },
    {
      'name': 'Pizza Corner',
      'cuisine': 'Italian',
      'rating': 4.2,
      'priceRange': '€€',
      'distance': 1.2,
      'openUntil': '22:30',
    },
    {
      'name': 'Dragon Palace',
      'cuisine': 'Asian',
      'rating': 4.6,
      'priceRange': '€€',
      'distance': 0.5,
      'openUntil': '23:30',
    },
    {
      'name': 'Burger House',
      'cuisine': 'American',
      'rating': 4.0,
      'priceRange': '€',
      'distance': 1.5,
      'openUntil': '24:00',
    },
    {
      'name': 'Chez Marie',
      'cuisine': 'French',
      'rating': 4.8,
      'priceRange': '€€€',
      'distance': 2.1,
      'openUntil': '22:00',
    },
  ];
}
