import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/user_profile.dart';

class UserProvider extends ChangeNotifier {
  UserProfile? _userProfile;
  bool _isProfileSetup = false;

  UserProfile? get userProfile => _userProfile;
  bool get isProfileSetup => _isProfileSetup;

  Future<void> loadUserProfile() async {
    try {
      final db = DatabaseHelper.instance;
      final results = await db.query('user_profile', limit: 1);
      
      if (results.isNotEmpty) {
        _userProfile = UserProfile.fromMap(results.first);
        _isProfileSetup = true;
      }
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading user profile: $e');
    }
  }

  Future<void> saveUserProfile(UserProfile profile) async {
    try {
      final db = DatabaseHelper.instance;
      final now = DateTime.now().toIso8601String();
      
      final profileData = profile.toMap();
      profileData['created_at'] = now;
      profileData['updated_at'] = now;
      
      if (_userProfile == null) {
        await db.insert('user_profile', profileData);
      } else {
        profileData['updated_at'] = now;
        await db.update(
          'user_profile',
          profileData,
          where: 'id = ?',
          whereArgs: [_userProfile!.id],
        );
      }
      
      _userProfile = profile;
      _isProfileSetup = true;
      notifyListeners();
    } catch (e) {
      debugPrint('Error saving user profile: $e');
    }
  }

  void clearUserProfile() {
    _userProfile = null;
    _isProfileSetup = false;
    notifyListeners();
  }
}
