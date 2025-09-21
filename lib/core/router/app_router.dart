import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';

import '../../screens/splash/splash_screen.dart';
import '../../screens/profile_setup/profile_setup_screen.dart';
import '../../screens/dashboard/dashboard_screen.dart';
import '../../screens/orientation/orientation_screen.dart';
import '../../screens/weather/weather_screen.dart';
import '../../screens/emergency/emergency_screen.dart';
import '../../screens/accommodation/accommodation_screen.dart';
import '../../screens/tourism_sites/tourism_sites_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/profile-setup',
        name: 'profile-setup',
        builder: (context, state) => const ProfileSetupScreen(),
      ),
      GoRoute(
        path: '/dashboard',
        name: 'dashboard',
        builder: (context, state) => const DashboardScreen(),
      ),
      GoRoute(
        path: '/orientation',
        name: 'orientation',
        builder: (context, state) => const OrientationScreen(),
      ),
      GoRoute(
        path: '/weather',
        name: 'weather',
        builder: (context, state) => const WeatherScreen(),
      ),
      GoRoute(
        path: '/emergency',
        name: 'emergency',
        builder: (context, state) => const EmergencyScreen(),
      ),
      GoRoute(
        path: '/accommodation',
        name: 'accommodation',
        builder: (context, state) => const AccommodationScreen(),
      ),
      GoRoute(
        path: '/tourism-sites',
        name: 'tourism-sites',
        builder: (context, state) => const TourismSitesScreen(),
      ),
      // TODO: Add routes for remaining services
    ],
  );
}
