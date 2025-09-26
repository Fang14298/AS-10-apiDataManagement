// === providers/auth_provider.dart ===

import 'package:flutter/material.dart';
import '../services/api_service.dart';

class AuthProvider with ChangeNotifier {
  String? _token;

  String? get token => _token;
  bool get isAuthenticated => _token != null;

  Future<bool> login(String username, String password) async {
    final token = await ApiService.login(username, password);
    if (token != null) {
      _token = token;
      notifyListeners();
      return true;
    } else {
      return false;
    }
  }

  void logout() {
    _token = null;
    notifyListeners();
  }
}