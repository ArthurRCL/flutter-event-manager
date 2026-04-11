import 'package:flutter/material.dart';
import '../models/user_profile.dart';
import '../core/database_helper.dart';

class AuthController extends ChangeNotifier {
  bool _isAuthenticated = false;
  UserProfile? _profile;

  bool get isAuthenticated => _isAuthenticated;
  UserProfile? get profile => _profile;

  Future<void> login(String email, String password) async {
    // Mock authentication logic
    _isAuthenticated = true;
    await fetchProfile();
  }

  Future<void> fetchProfile() async {
    _profile = await DatabaseHelper.instance.getProfile();
    notifyListeners();
  }

  Future<void> updateProfile(UserProfile newProfile) async {
    await DatabaseHelper.instance.updateProfile(newProfile);
    await fetchProfile();
  }

  void logout() {
    _isAuthenticated = false;
    _profile = null;
    notifyListeners();
  }
}
