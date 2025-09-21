import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../generated/l10n.dart';

class TourismCategories extends StatelessWidget {
  final String selectedCategory;
  final Function(String) onCategoryChanged;

  const TourismCategories({
    super.key,
    required this.selectedCategory,
    required this.onCategoryChanged,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final categories = [
      {'id': 'all', 'name': l10n.all, 'icon': Icons.apps},
      {'id': 'olympic', 'name': l10n.olympicVenues, 'icon': Icons.stadium},
      {'id': 'monument', 'name': l10n.monuments, 'icon': Icons.account_balance},
      {'id': 'museum', 'name': l10n.museums, 'icon': Icons.museum},
      {'id': 'historic', 'name': l10n.historicSites, 'icon': Icons.castle},
      {'id': 'park', 'name': l10n.parks, 'icon': Icons.park},
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.categories,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                final isSelected = selectedCategory == category['id'];
                
                return Container(
                  margin: const EdgeInsets.only(right: 12),
                  child: FilterChip(
                    selected: isSelected,
                    label: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          category['icon'] as IconData,
                          size: 16,
                          color: isSelected ? Colors.white : AppTheme.primaryColor,
                        ),
                        const SizedBox(width: 4),
                        Text(category['name'] as String),
                      ],
                    ),
                    onSelected: (selected) {
                      onCategoryChanged(category['id'] as String);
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
        ],
      ),
    );
  }
}
