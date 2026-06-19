import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  String? _userName;
  bool _isLoggedIn = false;

  String? get userName => _userName;
  bool get isLoggedIn => _isLoggedIn;

  Future<void> loadSession() async {
    final prefs = await SharedPreferences.getInstance();
    _userName = prefs.getString('user_name');
    _isLoggedIn = _userName != null;
    notifyListeners();
  }

  Future<void> saveUser(String name, String password) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_name', name);
    await prefs.setString('user_password', password);
    _userName = name;
    _isLoggedIn = true;
    notifyListeners();
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    _userName = null;
    _isLoggedIn = false;
    notifyListeners();
  }
}
