import 'package:flutter/material.dart';

class AppProvider extends ChangeNotifier {
  bool _isLoading = false;
  String _currentScreen = 'splash';
  bool _isOfflineMode = false;

  bool get isLoading => _isLoading;
  String get currentScreen => _currentScreen;
  bool get isOfflineMode => _isOfflineMode;

  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void setCurrentScreen(String screen) {
    _currentScreen = screen;
    notifyListeners();
  }

  void setOfflineMode(bool offline) {
    _isOfflineMode = offline;
    notifyListeners();
  }
}
