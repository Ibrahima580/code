import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../../core/theme/app_theme.dart';
import '../../generated/l10n.dart';
import 'widgets/current_weather_card.dart';
import 'widgets/hourly_forecast.dart';
import 'widgets/daily_forecast.dart';
import 'widgets/weather_details.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  Map<String, dynamic>? _weatherData;
  bool _isLoading = true;
  String _error = '';

  @override
  void initState() {
    super.initState();
    _loadWeatherData();
  }

  Future<void> _loadWeatherData() async {
    setState(() {
      _isLoading = true;
      _error = '';
    });

    try {
      // Simulate weather API call (in real app, use OpenWeatherMap or similar)
      await Future.delayed(const Duration(seconds: 1));
      
      // Mock weather data for Paris
      _weatherData = {
        'current': {
          'temperature': 24,
          'condition': 'Sunny',
          'icon': 'sunny',
          'feelsLike': 26,
          'humidity': 65,
          'windSpeed': 12,
          'pressure': 1013,
          'uvIndex': 6,
          'visibility': 10,
        },
        'hourly': [
          {'time': '14:00', 'temp': 24, 'icon': 'sunny'},
          {'time': '15:00', 'temp': 25, 'icon': 'sunny'},
          {'time': '16:00', 'temp': 26, 'icon': 'partly_cloudy'},
          {'time': '17:00', 'temp': 25, 'icon': 'partly_cloudy'},
          {'time': '18:00', 'temp': 23, 'icon': 'cloudy'},
          {'time': '19:00', 'temp': 22, 'icon': 'cloudy'},
        ],
        'daily': [
          {'day': 'Today', 'high': 26, 'low': 18, 'icon': 'sunny', 'condition': 'Sunny'},
          {'day': 'Tomorrow', 'high': 23, 'low': 16, 'icon': 'partly_cloudy', 'condition': 'Partly Cloudy'},
          {'day': 'Wednesday', 'high': 21, 'low': 14, 'icon': 'rainy', 'condition': 'Light Rain'},
          {'day': 'Thursday', 'high': 19, 'low': 12, 'icon': 'rainy', 'condition': 'Rain'},
          {'day': 'Friday', 'high': 22, 'low': 15, 'icon': 'cloudy', 'condition': 'Cloudy'},
          {'day': 'Saturday', 'high': 25, 'low': 17, 'icon': 'sunny', 'condition': 'Sunny'},
          {'day': 'Sunday', 'high': 27, 'low': 19, 'icon': 'sunny', 'condition': 'Sunny'},
        ],
      };
      
      setState(() {
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = 'Failed to load weather data: $e';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: Text(l10n.weather),
        backgroundColor: AppTheme.surfaceColor,
        actions: [
          IconButton(
            onPressed: _loadWeatherData,
            icon: _isLoading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppTheme.primaryColor,
                    ),
                  )
                : const Icon(Icons.refresh),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _loadWeatherData,
        child: _isLoading
            ? const Center(
                child: CircularProgressIndicator(
                  color: AppTheme.primaryColor,
                ),
              )
            : _error.isNotEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.error_outline,
                          size: 64,
                          color: AppTheme.errorColor,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _error,
                          style: const TextStyle(
                            color: AppTheme.errorColor,
                            fontSize: 16,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: _loadWeatherData,
                          child: Text(l10n.retry),
                        ),
                      ],
                    ),
                  )
                : SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Current Weather
                        CurrentWeatherCard(
                          weatherData: _weatherData!['current'],
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Hourly Forecast
                        HourlyForecast(
                          hourlyData: _weatherData!['hourly'],
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Weather Details
                        WeatherDetails(
                          weatherData: _weatherData!['current'],
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Daily Forecast
                        DailyForecast(
                          dailyData: _weatherData!['daily'],
                        ),
                      ],
                    ),
                  ),
      ),
    );
  }
}
