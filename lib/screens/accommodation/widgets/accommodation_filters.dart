import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../generated/l10n.dart';

class AccommodationFilters extends StatelessWidget {
  final String selectedType;
  final String priceRange;
  final double maxDistance;
  final Function(String) onTypeChanged;
  final Function(String) onPriceRangeChanged;
  final Function(double) onDistanceChanged;

  const AccommodationFilters({
    super.key,
    required this.selectedType,
    required this.priceRange,
    required this.maxDistance,
    required this.onTypeChanged,
    required this.onPriceRangeChanged,
    required this.onDistanceChanged,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Type Filter
          Text(
            l10n.accommodationType,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _FilterChip(
                  label: l10n.all,
                  isSelected: selectedType == 'all',
                  onSelected: () => onTypeChanged('all'),
                ),
                const SizedBox(width: 8),
                _FilterChip(
                  label: l10n.hotels,
                  isSelected: selectedType == 'hotel',
                  onSelected: () => onTypeChanged('hotel'),
                ),
                const SizedBox(width: 8),
                _FilterChip(
                  label: l10n.apartments,
                  isSelected: selectedType == 'apartment',
                  onSelected: () => onTypeChanged('apartment'),
                ),
                const SizedBox(width: 8),
                _FilterChip(
                  label: l10n.hostels,
                  isSelected: selectedType == 'hostel',
                  onSelected: () => onTypeChanged('hostel'),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          Row(
            children: [
              // Price Range Filter
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.priceRange,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: priceRange,
                      decoration: const InputDecoration(
                        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        isDense: true,
                      ),
                      items: [
                        DropdownMenuItem(value: 'all', child: Text(l10n.all)),
                        DropdownMenuItem(value: 'low', child: Text(l10n.budget)),
                        DropdownMenuItem(value: 'medium', child: Text(l10n.moderate)),
                        DropdownMenuItem(value: 'high', child: Text(l10n.luxury)),
                      ],
                      onChanged: (value) {
                        if (value != null) onPriceRangeChanged(value);
                      },
                    ),
                  ],
                ),
              ),
              
              const SizedBox(width: 16),
              
              // Distance Filter
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${l10n.maxDistance}: ${maxDistance.toStringAsFixed(1)} km',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Slider(
                      value: maxDistance,
                      min: 1.0,
                      max: 20.0,
                      divisions: 19,
                      activeColor: AppTheme.primaryColor,
                      onChanged: onDistanceChanged,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onSelected;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onSelected,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primaryColor : AppTheme.backgroundColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppTheme.primaryColor : AppTheme.textLight,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: isSelected ? Colors.white : AppTheme.textSecondary,
          ),
        ),
      ),
    );
  }
}
