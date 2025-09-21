import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/providers/language_provider.dart';
import '../../generated/l10n.dart';
import '../../core/theme/app_theme.dart';
import 'widgets/transport_options.dart';
import 'widgets/route_planner.dart';
import 'widgets/live_updates.dart';

class TransportScreen extends StatefulWidget {
  const TransportScreen({super.key});

  @override
  State<TransportScreen> createState() => _TransportScreenState();
}

class _TransportScreenState extends State<TransportScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: Text(S.of(context).transport),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: [
            Tab(text: S.of(context).transportOptions),
            Tab(text: S.of(context).routePlanner),
            Tab(text: S.of(context).liveUpdates),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          TransportOptions(),
          RoutePlanner(),
          LiveUpdates(),
        ],
      ),
    );
  }
}
