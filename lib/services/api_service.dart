import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  String? _baseUrl;
  String? _token;

  Future<void> _loadBaseUrl() async {
    final prefs = await SharedPreferences.getInstance();
    _baseUrl = prefs.getString('apiBaseUrl');
  }

  void setToken(String token) {
    _token = token;
  }

  void clearToken() {
    _token = null;
  }

  Future<http.Response> get(String endpoint) async {
    await _loadBaseUrl();
    if (_baseUrl == null) throw Exception('API base URL is not set');
    final headers = {'Content-Type': 'application/json'};
    if (_token != null) {
      headers['Authorization'] = 'Bearer $_token';
    }
    return http.get(Uri.parse('$_baseUrl$endpoint'), headers: headers);
  }

  Future<http.Response> post(String endpoint, dynamic data) async {
    await _loadBaseUrl();
    if (_baseUrl == null) throw Exception('API base URL is not set');
     final headers = {'Content-Type': 'application/json'};
    if (_token != null) {
      headers['Authorization'] = 'Bearer $_token';
    }
    return http.post(Uri.parse('$_baseUrl$endpoint'), headers: headers, body: data);
  }

   Future<http.Response> put(String endpoint, dynamic data) async {
    await _loadBaseUrl();
    if (_baseUrl == null) throw Exception('API base URL is not set');
     final headers = {'Content-Type': 'application/json'};
    if (_token != null) {
      headers['Authorization'] = 'Bearer $_token';
    }
    return http.put(Uri.parse('$_baseUrl$endpoint'), headers: headers, body: data);
  }


  Future<http.Response> delete(String endpoint) async {
    await _loadBaseUrl();
    if (_baseUrl == null) throw Exception('API base URL is not set');
     final headers = {'Content-Type': 'application/json'};
    if (_token != null) {
      headers['Authorization'] = 'Bearer $_token';
    }
    return http.delete(Uri.parse('$_baseUrl$endpoint'), headers: headers);
  }
}
