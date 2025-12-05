import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../repositories/auth_repository.dart';
import '../services/api_service.dart';

class ApiAuthRepository implements AuthRepository {
  final ApiService _apiService = ApiService();

  @override
  Future<String> login(String email, String password) async {
    final response = await _apiService.post('/auth/login', jsonEncode({
      'email': email,
      'password': password,
    }));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final token = data['token'];
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('authToken', token);
      _apiService.setToken(token);
      return token;
    } else {
      throw Exception('Failed to login');
    }
  }

  @override
  Future<void> register(String email, String password) async {
    final response = await _apiService.post('/auth/register', jsonEncode({
      'email': email,
      'password': password,
    }));

    if (response.statusCode != 201) {
      throw Exception('Failed to register');
    }
  }

  @override
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('authToken');
    _apiService.clearToken();
  }

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('authToken');
    if (token != null && token.isNotEmpty) {
      _apiService.setToken(token);
    }
  }
}
