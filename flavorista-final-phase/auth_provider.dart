import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/models.dart';

class AuthProvider extends ChangeNotifier {
  static const String _loggedInKey = 'flavorista_logged_in';
  static const String _onboardingKey = 'flavorista_onboarding_done';
  static const String _nameKey = 'flavorista_user_name';
  static const String _emailKey = 'flavorista_user_email';
  static const String _phoneKey = 'flavorista_user_phone';
  static const String _addressKey = 'flavorista_user_address';

  bool _isLoggedIn = false;
  bool _onboardingCompleted = false;
  UserModel _currentUser = const UserModel(
    name: 'Arafat Hossain',
    email: 'student@flavorista.app',
    phone: '+880 1700-000000',
    address: 'University Road, Sylhet',
  );

  bool get isLoggedIn => _isLoggedIn;
  bool get onboardingCompleted => _onboardingCompleted;
  UserModel get currentUser => _currentUser;

  Future<void> loadSession() async {
    final prefs = await SharedPreferences.getInstance();
    _isLoggedIn = prefs.getBool(_loggedInKey) ?? false;
    _onboardingCompleted = prefs.getBool(_onboardingKey) ?? false;
    _currentUser = UserModel(
      name: prefs.getString(_nameKey) ?? _currentUser.name,
      email: prefs.getString(_emailKey) ?? _currentUser.email,
      phone: prefs.getString(_phoneKey) ?? _currentUser.phone,
      address: prefs.getString(_addressKey) ?? _currentUser.address,
    );
    notifyListeners();
  }

  Future<void> completeOnboarding() async {
    _onboardingCompleted = true;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_onboardingKey, true);
    notifyListeners();
  }

  Future<void> login(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final derivedName = email.split('@').first;
    final formattedName = derivedName.isEmpty
        ? _currentUser.name
        : derivedName[0].toUpperCase() + derivedName.substring(1);

    _currentUser = _currentUser.copyWith(
      name: prefs.getString(_nameKey) ?? formattedName,
      email: email.trim(),
    );
    _isLoggedIn = true;

    await prefs.setBool(_loggedInKey, true);
    await prefs.setBool(_onboardingKey, true);
    await prefs.setString(_nameKey, _currentUser.name);
    await prefs.setString(_emailKey, _currentUser.email);
    notifyListeners();
  }

  Future<void> register({
    required String name,
    required String email,
    required String phone,
    required String address,
  }) async {
    _currentUser = UserModel(
      name: name.trim(),
      email: email.trim(),
      phone: phone.trim(),
      address: address.trim(),
    );
    _isLoggedIn = true;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_loggedInKey, true);
    await prefs.setBool(_onboardingKey, true);
    await prefs.setString(_nameKey, _currentUser.name);
    await prefs.setString(_emailKey, _currentUser.email);
    await prefs.setString(_phoneKey, _currentUser.phone);
    await prefs.setString(_addressKey, _currentUser.address);
    notifyListeners();
  }

  Future<void> updateProfile({
    required String name,
    required String phone,
    required String address,
  }) async {
    _currentUser = _currentUser.copyWith(
      name: name.trim(),
      phone: phone.trim(),
      address: address.trim(),
    );
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_nameKey, _currentUser.name);
    await prefs.setString(_phoneKey, _currentUser.phone);
    await prefs.setString(_addressKey, _currentUser.address);
    notifyListeners();
  }

  Future<void> logout() async {
    _isLoggedIn = false;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_loggedInKey, false);
    notifyListeners();
  }
}
