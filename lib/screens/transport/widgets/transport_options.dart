import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../generated/l10n.dart';

class TransportOptions extends StatelessWidget {
  const TransportOptions({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).availableTransport,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.textColor,
            ),
          ),
          const SizedBox(height: 16),
          _buildTransportCard(
            context,
            'Metro',
            Icons.train,
            S.of(context).metroDescription,
            AppTheme.primaryColor,
          ),
          const SizedBox(height: 12),
          _buildTransportCard(
            context,
            'Bus',
            Icons.directions_bus,
            S.of(context).busDescription,
            AppTheme.accentColor,
          ),
          const SizedBox(height: 12),
          _buildTransportCard(
            context,
            'Taxi',
            Icons.local_taxi,
            S.of(context).taxiDescription,
            AppTheme.secondaryColor,
          ),
          const SizedBox(height: 12),
          _buildTransportCard(
            context,
            'Bike',
            Icons.directions_bike,
            S.of(context).bikeDescription,
            Colors.green,
          ),
          const SizedBox(height: 12),
          _buildTransportCard(
            context,
            'Walk',
            Icons.directions_walk,
            S.of(context).walkDescription,
            Colors.orange,
          ),
        ],
      ),
    );
  }

  Widget _buildTransportCard(
    BuildContext context,
    String title,
    IconData icon,
    String description,
    Color color,
  ) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [color.withOpacity(0.1), Colors.white],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: Colors.white, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.textColor.withOpacity(0.7),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: color,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}
