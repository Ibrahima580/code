import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_theme.dart';
import '../../../generated/l10n.dart';

class ServiceGrid extends StatelessWidget {
  const ServiceGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    final services = [
      {
        'title': l10n.orientation,
        'icon': Icons.map_outlined,
        'color': AppTheme.primaryColor,
        'route': '/orientation',
      },
      {
        'title': l10n.accommodation,
        'icon': Icons.hotel_outlined,
        'color': AppTheme.secondaryColor,
        'route': '/accommodation',
      },
      {
        'title': l10n.tourismSites,
        'icon': Icons.place_outlined,
        'color': AppTheme.accentColor,
        'route': '/tourism-sites',
      },
      {
        'title': l10n.weather,
        'icon': Icons.wb_sunny_outlined,
        'color': const Color(0xFF4CAF50),
        'route': '/weather',
      },
      {
        'title': l10n.todoList,
        'icon': Icons.checklist_outlined,
        'color': const Color(0xFF9C27B0),
        'route': '/todo-list',
      },
      {
        'title': l10n.calendar,
        'icon': Icons.calendar_today_outlined,
        'color': const Color(0xFFE91E63),
        'route': '/calendar',
      },
      {
        'title': l10n.emergency,
        'icon': Icons.emergency_outlined,
        'color': AppTheme.errorColor,
        'route': '/emergency',
      },
      {
        'title': l10n.ticketing,
        'icon': Icons.confirmation_number_outlined,
        'color': const Color(0xFF607D8B),
        'route': '/ticketing',
      },
      {
        'title': l10n.restaurants,
        'icon': Icons.restaurant_outlined,
        'color': const Color(0xFFFF9800),
        'route': '/restaurants',
      },
      {
        'title': l10n.transport,
        'icon': Icons.directions_bus_outlined,
        'color': const Color(0xFF3F51B5),
        'route': '/transport',
      },
      {
        'title': l10n.currencyExchange,
        'icon': Icons.currency_exchange_outlined,
        'color': const Color(0xFF795548),
        'route': '/currency-exchange',
      },
      {
        'title': l10n.aiDiscovery,
        'icon': Icons.smart_toy_outlined,
        'color': const Color(0xFF00BCD4),
        'route': '/ai-discovery',
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1.1,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: services.length,
        itemBuilder: (context, index) {
          final service = services[index];
          return _ServiceCard(
            title: service['title'] as String,
            icon: service['icon'] as IconData,
            color: service['color'] as Color,
            onTap: () {
              final route = service['route'] as String;
              if (['/orientation', '/weather', '/emergency', '/accommodation', '/tourism-sites'].contains(route)) {
                context.push(route);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${service['title']} - Coming Soon!'),
                    backgroundColor: service['color'] as Color,
                  ),
                );
              }
            },
          );
        },
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ServiceCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.surfaceColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Icon(
                icon,
                size: 30,
                color: color,
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
