import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../generated/l10n.dart';

class LiveUpdates extends StatelessWidget {
  const LiveUpdates({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _refreshUpdates,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            S.of(context).liveTransportUpdates,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.textColor,
            ),
          ),
          const SizedBox(height: 16),
          _buildUpdateCard(
            context,
            'Metro Line 1',
            S.of(context).normalService,
            Icons.train,
            Colors.green,
            '2 min ago',
          ),
          const SizedBox(height: 12),
          _buildUpdateCard(
            context,
            'Bus Route 42',
            S.of(context).minorDelays,
            Icons.directions_bus,
            Colors.orange,
            '5 min ago',
          ),
          const SizedBox(height: 12),
          _buildUpdateCard(
            context,
            'Metro Line 14',
            S.of(context).serviceDisruption,
            Icons.train,
            Colors.red,
            '10 min ago',
          ),
          const SizedBox(height: 12),
          _buildUpdateCard(
            context,
            'Bike Stations',
            S.of(context).availableBikes,
            Icons.directions_bike,
            Colors.green,
            '1 min ago',
          ),
        ],
      ),
    );
  }

  Widget _buildUpdateCard(
    BuildContext context,
    String title,
    String status,
    IconData icon,
    Color statusColor,
    String timestamp,
  ) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: statusColor, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    status,
                    style: TextStyle(
                      fontSize: 14,
                      color: statusColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    timestamp,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppTheme.textColor.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _refreshUpdates() async {
    await Future.delayed(const Duration(seconds: 2));
  }
}
