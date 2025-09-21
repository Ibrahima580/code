import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../generated/l10n.dart';
import 'widgets/tourism_categories.dart';
import 'widgets/tourism_sites_list.dart';
import 'widgets/featured_sites.dart';

class TourismSitesScreen extends StatefulWidget {
  const TourismSitesScreen({super.key});

  @override
  State<TourismSitesScreen> createState() => _TourismSitesScreenState();
}

class _TourismSitesScreenState extends State<TourismSitesScreen> {
  String _selectedCategory = 'all';
  bool _favoritesOnly = false;

  final List<Map<String, dynamic>> _tourismSites = [
    {
      'id': 1,
      'name': 'Eiffel Tower',
      'category': 'monument',
      'description': 'Iconic iron lattice tower and symbol of Paris',
      'address': 'Champ de Mars, 5 Avenue Anatole France, Paris',
      'distance': 2.1,
      'rating': 4.6,
      'entryFee': '€29.40',
      'openingHours': '9:30 AM - 11:45 PM',
      'images': ['/placeholder.svg?height=200&width=300'],
      'isFavorite': true,
      'isOlympicVenue': false,
      'estimatedVisitTime': '2-3 hours',
    },
    {
      'id': 2,
      'name': 'Stade de France',
      'category': 'olympic',
      'description': 'Main Olympic stadium hosting opening and closing ceremonies',
      'address': 'Saint-Denis, France',
      'distance': 8.5,
      'rating': 4.4,
      'entryFee': 'Varies by event',
      'openingHours': 'Event dependent',
      'images': ['/placeholder.svg?height=200&width=300'],
      'isFavorite': false,
      'isOlympicVenue': true,
      'estimatedVisitTime': '3-4 hours',
    },
    {
      'id': 3,
      'name': 'Louvre Museum',
      'category': 'museum',
      'description': 'World\'s largest art museum and historic monument',
      'address': 'Rue de Rivoli, Paris',
      'distance': 1.8,
      'rating': 4.5,
      'entryFee': '€17',
      'openingHours': '9:00 AM - 6:00 PM',
      'images': ['/placeholder.svg?height=200&width=300'],
      'isFavorite': true,
      'isOlympicVenue': false,
      'estimatedVisitTime': '3-5 hours',
    },
    {
      'id': 4,
      'name': 'Notre-Dame Cathedral',
      'category': 'historic',
      'description': 'Medieval Catholic cathedral and architectural masterpiece',
      'address': 'Île de la Cité, Paris',
      'distance': 1.2,
      'rating': 4.3,
      'entryFee': 'Free (exterior)',
      'openingHours': 'Under restoration',
      'images': ['/placeholder.svg?height=200&width=300'],
      'isFavorite': false,
      'isOlympicVenue': false,
      'estimatedVisitTime': '1-2 hours',
    },
    {
      'id': 5,
      'name': 'Olympic Aquatics Centre',
      'category': 'olympic',
      'description': 'State-of-the-art swimming and diving venue',
      'address': 'Saint-Denis, France',
      'distance': 9.2,
      'rating': 4.7,
      'entryFee': 'Varies by event',
      'openingHours': 'Event dependent',
      'images': ['/placeholder.svg?height=200&width=300'],
      'isFavorite': true,
      'isOlympicVenue': true,
      'estimatedVisitTime': '2-3 hours',
    },
    {
      'id': 6,
      'name': 'Sacré-Cœur Basilica',
      'category': 'historic',
      'description': 'Roman Catholic church with stunning city views',
      'address': '35 Rue du Chevalier de la Barre, Montmartre',
      'distance': 3.4,
      'rating': 4.4,
      'entryFee': 'Free (church), €8 (dome)',
      'openingHours': '6:00 AM - 10:30 PM',
      'images': ['/placeholder.svg?height=200&width=300'],
      'isFavorite': false,
      'isOlympicVenue': false,
      'estimatedVisitTime': '1-2 hours',
    },
  ];

  List<Map<String, dynamic>> get _filteredSites {
    return _tourismSites.where((site) {
      // Category filter
      if (_selectedCategory != 'all' && site['category'] != _selectedCategory) {
        return false;
      }
      
      // Favorites filter
      if (_favoritesOnly && !site['isFavorite']) {
        return false;
      }
      
      return true;
    }).toList();
  }

  List<Map<String, dynamic>> get _featuredSites {
    return _tourismSites.where((site) => site['rating'] >= 4.5).take(3).toList();
  }

  void _toggleFavorite(int siteId) {
    setState(() {
      final index = _tourismSites.indexWhere((site) => site['id'] == siteId);
      if (index != -1) {
        _tourismSites[index]['isFavorite'] = !_tourismSites[index]['isFavorite'];
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: Text(l10n.tourismSites),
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
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Featured Sites
            if (!_favoritesOnly && _selectedCategory == 'all') ...[
              FeaturedSites(
                sites: _featuredSites,
                onToggleFavorite: _toggleFavorite,
              ),
              const SizedBox(height: 16),
            ],
            
            // Categories
            TourismCategories(
              selectedCategory: _selectedCategory,
              onCategoryChanged: (category) {
                setState(() {
                  _selectedCategory = category;
                });
              },
            ),
            
            // Results Count
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  Text(
                    '${_filteredSites.length} ${l10n.sitesFound}',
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
            
            // Sites List
            TourismSitesList(
              sites: _filteredSites,
              onToggleFavorite: _toggleFavorite,
            ),
          ],
        ),
      ),
    );
  }
}
