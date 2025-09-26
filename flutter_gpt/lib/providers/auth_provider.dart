import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class AuthProvider extends ChangeNotifier {
  String? _token;
  bool _isLoading = false;
  String? _lastError;

  bool get isAuthenticated => _token != null;
  bool get isLoading => _isLoading;
  String? get lastError => _lastError;

  Future<bool> login(String username, String password) async {
    _isLoading = true;
    _lastError = null;
    notifyListeners();
    try {
      final uri = Uri.https('fakestoreapi.com', '/auth/login');
      final response = await http
          .post(
            uri,
            headers: {
              'Content-Type': 'application/json',
            },
            body: jsonEncode({
              'username': username,
              'password': password,
            }),
          )
          .timeout(const Duration(seconds: 15));
      if (response.statusCode == 200 || response.statusCode == 201) {
        final decoded = json.decode(response.body) as Map<String, dynamic>;
        final token = decoded['token'] as String?;
        if (token != null && token.isNotEmpty) {
          _token = token;
          return true;
        }
      }
      // Fallback to form-encoded as a compatibility measure
      final fallback = await http.post(
        uri,
        body: {
          'username': username,
          'password': password,
        },
      ).timeout(const Duration(seconds: 15));
      if (fallback.statusCode == 200 || fallback.statusCode == 201) {
        final decoded = json.decode(fallback.body) as Map<String, dynamic>;
        final token = decoded['token'] as String?;
        if (token != null && token.isNotEmpty) {
          _token = token;
          return true;
        }
      }
      _lastError = _extractError(response) ??
          _extractError(fallback) ??
          'Login failed (${response.statusCode})';
      return false;
    } catch (e) {
      _lastError = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void logout() {
    _token = null;
    notifyListeners();
  }

  String? _extractError(http.Response response) {
    try {
      final body = json.decode(response.body);
      if (body is Map<String, dynamic>) {
        final msg = body['message'] ?? body['error'] ?? body['detail'];
        if (msg is String && msg.isNotEmpty) return msg;
      }
    } catch (_) {}
    return null;
  }
}
