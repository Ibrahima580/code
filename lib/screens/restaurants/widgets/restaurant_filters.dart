import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../generated/l10n.dart';

class RestaurantFilters extends StatelessWidget {
  final String selectedCuisine;
  final String selectedPriceRange;
  final double selectedRating;
  final Function(String) onCuisineChanged;
  final Function(String) onPriceRangeChanged;
  final Function(double) onRatingChanged;

  const RestaurantFilters({
    super.key,
    required this.selectedCuisine,
    required this.selectedPriceRange,
    required this.selectedRating,
    required this.onCuisineChanged,
    required this.onPriceRangeChanged,
    required this.onRatingChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).filters,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppTheme.textColor,
            ),
          ),
          const SizedBox(height: 16),
          _buildCuisineFilter(context),
          const SizedBox(height: 16),
          _buildPriceRangeFilter(context),
          const SizedBox(height: 16),
          _buildRatingFilter(context),
        ],
      ),
    );
  }

  Widget _buildCuisineFilter(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          S.of(context).cuisine,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppTheme.textColor,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            _buildFilterChip('all', S.of(context).all, selectedCuisine, onCuisineChanged),
            _buildFilterChip('french', S.of(context).french, selectedCuisine, onCuisineChanged),
            _buildFilterChip('italian', S.of(context).italian, selectedCuisine, onCuisineChanged),
            _buildFilterChip('asian', S.of(context).asian, selectedCuisine, onCuisineChanged),
            _buildFilterChip('american', S.of(context).american, selectedCuisine, onCuisineChanged),
          ],
        ),
      ],
    );
  }

  Widget _buildPriceRangeFilter(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          S.of(context).priceRange,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppTheme.textColor,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            _buildFilterChip('all', S.of(context).all, selectedPriceRange, onPriceRangeChanged),
            _buildFilterChip('budget', '€', selectedPriceRange, onPriceRangeChanged),
            _buildFilterChip('mid', '€€', selectedPriceRange, onPriceRangeChanged),
            _buildFilterChip('expensive', '€€€', selectedPriceRange, onPriceRangeChanged),
          ],
        ),
      ],
    );
  }

  Widget _buildRatingFilter(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          S.of(context).minimumRating,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppTheme.textColor,
          ),
        ),
        const SizedBox(height: 8),
        Slider(
          value: selectedRating,
          min: 0.0,
          max: 5.0,
          divisions: 10,
          activeColor: AppTheme.primaryColor,
          label: selectedRating == 0.0 ? S.of(context).any : selectedRating.toStringAsFixed(1),
          onChanged: onRatingChanged,
        ),
      ],
    );
  }

  Widget _buildFilterChip(String value, String label, String selectedValue, Function(String) onChanged) {
    final isSelected = selectedValue == value;
    return FilterChip(
      selected: isSelected,
      onSelected: (selected) => onChanged(value),
      label: Text(label),
      selectedColor: AppTheme.primaryColor.withOpacity(0.2),
      checkmarkColor: AppTheme.primaryColor,
    );
  }
}
