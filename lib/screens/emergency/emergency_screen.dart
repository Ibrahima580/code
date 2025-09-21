import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/theme/app_theme.dart';
import '../../generated/l10n.dart';
import 'widgets/emergency_contact_card.dart';
import 'widgets/quick_emergency_actions.dart';

class EmergencyScreen extends StatefulWidget {
  const EmergencyScreen({super.key});

  @override
  State<EmergencyScreen> createState() => _EmergencyScreenState();
}

class _EmergencyScreenState extends State<EmergencyScreen> {
  final List<Map<String, dynamic>> _emergencyContacts = [
    {
      'name': 'Emergency Services',
      'number': '112',
      'description': 'General emergency number for EU',
      'icon': Icons.emergency,
      'color': AppTheme.errorColor,
      'category': 'emergency',
    },
    {
      'name': 'Police',
      'number': '17',
      'description': 'French National Police',
      'icon': Icons.local_police,
      'color': const Color(0xFF1976D2),
      'category': 'police',
    },
    {
      'name': 'Fire Department',
      'number': '18',
      'description': 'Fire and rescue services',
      'icon': Icons.local_fire_department,
      'color': AppTheme.errorColor,
      'category': 'fire',
    },
    {
      'name': 'Medical Emergency',
      'number': '15',
      'description': 'SAMU - Medical emergency',
      'icon': Icons.medical_services,
      'color': const Color(0xFF4CAF50),
      'category': 'medical',
    },
    {
      'name': 'Tourist Police',
      'number': '+33 1 53 71 53 71',
      'description': 'Specialized tourist assistance',
      'icon': Icons.support_agent,
      'color': AppTheme.primaryColor,
      'category': 'tourist',
    },
    {
      'name': 'Embassy Assistance',
      'number': '+33 1 43 12 22 22',
      'description': 'US Embassy emergency line',
      'icon': Icons.account_balance,
      'color': const Color(0xFF795548),
      'category': 'embassy',
    },
  ];

  String _selectedCategory = 'all';

  final List<Map<String, String>> _categories = [
    {'id': 'all', 'name': 'All'},
    {'id': 'emergency', 'name': 'Emergency'},
    {'id': 'medical', 'name': 'Medical'},
    {'id': 'police', 'name': 'Police'},
    {'id': 'tourist', 'name': 'Tourist'},
  ];

  List<Map<String, dynamic>> get _filteredContacts {
    if (_selectedCategory == 'all') {
      return _emergencyContacts;
    }
    return _emergencyContacts
        .where((contact) => contact['category'] == _selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: Text(l10n.emergency),
        backgroundColor: AppTheme.errorColor,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Emergency Alert Banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: AppTheme.errorColor,
            child: Row(
              children: [
                const Icon(
                  Icons.warning,
                  color: Colors.white,
                  size: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l10n.emergencyBanner,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Quick Emergency Actions
                  const QuickEmergencyActions(),
                  
                  const SizedBox(height: 24),
                  
                  // Category Filter
                  Text(
                    l10n.emergencyContacts,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  SizedBox(
                    height: 40,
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
                            label: Text(category['name']!),
                            onSelected: (selected) {
                              setState(() {
                                _selectedCategory = category['id']!;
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
                  
                  const SizedBox(height: 16),
                  
                  // Emergency Contacts List
                  ...(_filteredContacts.map((contact) => 
                    EmergencyContactCard(contact: contact)
                  ).toList()),
                  
                  const SizedBox(height: 24),
                  
                  // Important Information
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.surfaceColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppTheme.primaryColor.withOpacity(0.2),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.info_outline,
                              color: AppTheme.primaryColor,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              l10n.importantInformation,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.textPrimary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          l10n.emergencyTips,
                          style: const TextStyle(
                            fontSize: 14,
                            color: AppTheme.textSecondary,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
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
