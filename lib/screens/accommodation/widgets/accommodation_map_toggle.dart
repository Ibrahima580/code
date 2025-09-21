import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';

class AccommodationMapToggle extends StatelessWidget {
  final bool showMap;
  final Function(bool) onToggle;

  const AccommodationMapToggle({
    super.key,
    required this.showMap,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () => onToggle(!showMap),
      icon: Icon(
        showMap ? Icons.list : Icons.map,
        color: showMap ? AppTheme.primaryColor : null,
      ),
    );
  }
}
