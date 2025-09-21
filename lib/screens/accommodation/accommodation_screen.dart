import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../generated/l10n.dart';
import 'widgets/accommodation_filters.dart';
import 'widgets/accommodation_list.dart';
import 'widgets/accommodation_map_toggle.dart';

class AccommodationScreen extends StatefulWidget {
  const AccommodationScreen({super.key});

  @override
  State<AccommodationScreen> createState() => _AccommodationScreenState();
}

class _AccommodationScreenState extends State<AccommodationScreen> {
  String _selectedType = 'all';
  String _priceRange = 'all';
  double _maxDistance = 10.0;
  bool _showMap = false;
  bool _favoritesOnly = false;

  final List<Map<String, dynamic>> _accommodations = [
    {
      'id': 1,
      'name': 'Hotel Olympic Paris',
      'type': 'hotel',
      'address': '15 Rue de la Paix, Paris',
      'distance': 0.8,
      'rating': 4.5,
      'price': 180,
      'priceRange': 'high',
      'amenities': ['WiFi', 'Pool', 'Gym', 'Restaurant'],
      'images': ['/placeholder.svg?height=200&width=300'],
      'isFavorite': false,
      'description': 'Luxury hotel in the heart of Paris, close to Olympic venues.',
    },
    {
      'id': 2,
      'name': 'Cozy Apartment Montmartre',
      'type': 'apartment',
      'address': '42 Rue des Martyrs, Montmartre',
      'distance': 2.1,
      'rating': 4.2,
      'price': 95,
      'priceRange': 'medium',
      'amenities': ['WiFi', 'Kitchen', 'Balcony'],
      'images': ['/placeholder.svg?height=200&width=300'],
      'isFavorite': true,
      'description': 'Charming apartment with stunning views of the city.',
    },
    {
      'id': 3,
      'name': 'Budget Hostel Central',
      'type': 'hostel',
      'address': '8 Boulevard Saint-Michel, Latin Quarter',
      'distance': 1.5,
      'rating': 3.8,
      'price': 35,
      'priceRange': 'low',
      'amenities': ['WiFi', 'Shared Kitchen', 'Lounge'],
      'images': ['/placeholder.svg?height=200&width=300'],
      'isFavorite': false,
      'description': 'Affordable accommodation perfect for budget travelers.',
    },
    {
      'id': 4,
      'name': 'Boutique Hotel Le Marais',
      'type': 'hotel',
      'address': '25 Rue des Rosiers, Le Marais',
      'distance': 1.2,
      'rating': 4.7,
      'price': 220,
      'priceRange': 'high',
      'amenities': ['WiFi', 'Spa', 'Restaurant', 'Concierge'],
      'images': ['/placeholder.svg?height=200&width=300'],
      'isFavorite': false,
      'description': 'Elegant boutique hotel in the historic Marais district.',
    },
    {
      'id': 5,
      'name': 'Modern Studio Bastille',
      'type': 'apartment',
      'address': '18 Rue de la Roquette, Bastille',
      'distance': 3.2,
      'rating': 4.0,
      'price': 75,
      'priceRange': 'medium',
      'amenities': ['WiFi', 'Kitchen', 'Washing Machine'],
      'images': ['/placeholder.svg?height=200&width=300'],
      'isFavorite': true,
      'description': 'Contemporary studio in vibrant Bastille neighborhood.',
    },
  ];

  List<Map<String, dynamic>> get _filteredAccommodations {
    return _accommodations.where((accommodation) {
      // Type filter
      if (_selectedType != 'all' && accommodation['type'] != _selectedType) {
        return false;
      }
      
      // Price range filter
      if (_priceRange != 'all' && accommodation['priceRange'] != _priceRange) {
        return false;
      }
      
      // Distance filter
      if (accommodation['distance'] > _maxDistance) {
        return false;
      }
      
      // Favorites filter
      if (_favoritesOnly && !accommodation['isFavorite']) {
        return false;
      }
      
      return true;
    }).toList();
  }

  void _toggleFavorite(int accommodationId) {
    setState(() {
      final index = _accommodations.indexWhere((acc) => acc['id'] == accommodationId);
      if (index != -1) {
        _accommodations[index]['isFavorite'] = !_accommodations[index]['isFavorite'];
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: Text(l10n.accommodation),
        backgroundColor: AppTheme.surfaceColor,
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                _favoritesOnly = !_favoritesOnly;
              });
            },
            icon: Icon(
              _favoritesOnly ? Icons.favorite : Icons.favorite_border,
              color: _favoritesOnly ? AppTheme.errorColor : null,
            ),
          ),
          AccommodationMapToggle(
            showMap: _showMap,
            onToggle: (value) {
              setState(() {
                _showMap = value;
              });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Filters
          AccommodationFilters(
            selectedType: _selectedType,
            priceRange: _priceRange,
            maxDistance: _maxDistance,
            onTypeChanged: (type) {
              setState(() {
                _selectedType = type;
              });
            },
            onPriceRangeChanged: (range) {
              setState(() {
                _priceRange = range;
              });
            },
            onDistanceChanged: (distance) {
              setState(() {
                _maxDistance = distance;
              });
            },
          ),
          
          // Results Count
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Text(
                  '${_filteredAccommodations.length} ${l10n.accommodationsFound}',
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppTheme.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (_favoritesOnly) ...[
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppTheme.errorColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      l10n.favoritesOnly,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppTheme.errorColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          
          // Accommodation List
          Expanded(
            child: AccommodationList(
              accommodations: _filteredAccommodations,
              showMap: _showMap,
              onToggleFavorite: _toggleFavorite,
            ),
          ),
        ],
      ),
    );
  }
}
