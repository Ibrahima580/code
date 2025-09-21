import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../../../core/theme/app_theme.dart';
import '../../../generated/l10n.dart';

class NearbyPlaces extends StatefulWidget {
  final Position? currentPosition;

  const NearbyPlaces({
    super.key,
    this.currentPosition,
  });

  @override
  State<NearbyPlaces> createState() => _NearbyPlacesState();
}

class _NearbyPlacesState extends State<NearbyPlaces> {
  String _selectedCategory = 'all';
  
  final List<Map<String, dynamic>> _categories = [
    {'id': 'all', 'name': 'All', 'icon': Icons.apps},
    {'id': 'restaurants', 'name': 'Restaurants', 'icon': Icons.restaurant},
    {'id': 'hotels', 'name': 'Hotels', 'icon': Icons.hotel},
    {'id': 'attractions', 'name': 'Attractions', 'icon': Icons.place},
    {'id': 'transport', 'name': 'Transport', 'icon': Icons.directions_bus},
  ];

  final List<Map<String, dynamic>> _nearbyPlaces = [
    {
      'name': 'Le Petit Bistro',
      'category': 'restaurants',
      'distance': '0.2 km',
      'rating': 4.5,
      'type': 'French Restaurant',
      'icon': Icons.restaurant,
      'color': AppTheme.secondaryColor,
    },
    {
      'name': 'Hotel Olympic',
      'category': 'hotels',
      'distance': '0.5 km',
      'rating': 4.2,
      'type': 'Hotel',
      'icon': Icons.hotel,
      'color': AppTheme.primaryColor,
    },
    {
      'name': 'Metro Station',
      'category': 'transport',
      'distance': '0.1 km',
      'rating': 4.0,
      'type': 'Public Transport',
      'icon': Icons.train,
      'color': AppTheme.accentColor,
    },
    {
      'name': 'Olympic Park',
      'category': 'attractions',
      'distance': '1.2 km',
      'rating': 4.8,
      'type': 'Sports Venue',
      'icon': Icons.stadium,
      'color': const Color(0xFF4CAF50),
    },
    {
      'name': 'Café de Paris',
      'category': 'restaurants',
      'distance': '0.3 km',
      'rating': 4.3,
      'type': 'Café',
      'icon': Icons.local_cafe,
      'color': AppTheme.secondaryColor,
    },
  ];

  List<Map<String, dynamic>> get _filteredPlaces {
    if (_selectedCategory == 'all') {
      return _nearbyPlaces;
    }
    return _nearbyPlaces
        .where((place) => place['category'] == _selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Category Filter
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final category = _categories[index];
                final isSelected = _selectedCategory == category['id'];
                
                return Container(
                  margin: const EdgeInsets.only(right: 12),
                  child: FilterChip(
                    selected: isSelected,
                    label: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          category['icon'],
                          size: 16,
                          color: isSelected ? Colors.white : AppTheme.primaryColor,
                        ),
                        const SizedBox(width: 4),
                        Text(category['name']),
                      ],
                    ),
                    onSelected: (selected) {
                      setState(() {
                        _selectedCategory = category['id'];
                      });
                    },
                    selectedColor: AppTheme.primaryColor,
                    checkmarkColor: Colors.white,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : AppTheme.primaryColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              },
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Places List
          Text(
            widget.currentPosition != null 
                ? l10n.nearbyPlaces 
                : l10n.popularPlaces,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
            ),
          ),
          
          const SizedBox(height: 16),
          
          if (widget.currentPosition == null) ...[
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.warningColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppTheme.warningColor.withOpacity(0.3),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.location_off,
                    color: AppTheme.warningColor,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      l10n.locationRequiredForNearby,
                      style: TextStyle(
                        color: AppTheme.warningColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
          
          Expanded(
            child: ListView.builder(
              itemCount: _filteredPlaces.length,
              itemBuilder: (context, index) {
                final place = _filteredPlaces[index];
                return _PlaceCard(place: place);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _PlaceCard extends StatelessWidget {
  final Map<String, dynamic> place;

  const _PlaceCard({required this.place});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: (place['color'] as Color).withOpacity(0.1),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Icon(
                place['icon'],
                color: place['color'],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    place['name'],
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    place['type'],
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        Icons.star,
                        size: 16,
                        color: Colors.amber,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        place['rating'].toString(),
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Icon(
                        Icons.location_on,
                        size: 16,
                        color: AppTheme.primaryColor,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        place['distance'],
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: AppTheme.primaryColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () {
                // TODO: Show directions or more details
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Get directions to ${place['name']}'),
                    backgroundColor: place['color'],
                  ),
                );
              },
              icon: const Icon(
                Icons.directions,
                color: AppTheme.primaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
