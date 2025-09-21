import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/providers/language_provider.dart';
import '../../generated/l10n.dart';
import '../../core/theme/app_theme.dart';
import 'widgets/restaurant_filters.dart';
import 'widgets/restaurant_list.dart';
import 'widgets/featured_restaurants.dart';

class RestaurantsScreen extends StatefulWidget {
  const RestaurantsScreen({super.key});

  @override
  State<RestaurantsScreen> createState() => _RestaurantsScreenState();
}

class _RestaurantsScreenState extends State<RestaurantsScreen> {
  String _selectedCuisine = 'all';
  String _selectedPriceRange = 'all';
  double _selectedRating = 0.0;
  bool _showFilters = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: Text(S.of(context).restaurants),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(_showFilters ? Icons.filter_list_off : Icons.filter_list),
            onPressed: () {
              setState(() {
                _showFilters = !_showFilters;
              });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          if (_showFilters)
            RestaurantFilters(
              selectedCuisine: _selectedCuisine,
              selectedPriceRange: _selectedPriceRange,
              selectedRating: _selectedRating,
              onCuisineChanged: (value) {
                setState(() {
                  _selectedCuisine = value;
                });
              },
              onPriceRangeChanged: (value) {
                setState(() {
                  _selectedPriceRange = value;
                });
              },
              onRatingChanged: (value) {
                setState(() {
                  _selectedRating = value;
                });
              },
            ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const FeaturedRestaurants(),
                  RestaurantList(
                    selectedCuisine: _selectedCuisine,
                    selectedPriceRange: _selectedPriceRange,
                    selectedRating: _selectedRating,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
