
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  @override
  void initState() {
    super.initState();
    _checkConfiguration();
  }

  Future<void> _checkConfiguration() async {
    final prefs = await SharedPreferences.getInstance();
    final navigator = Navigator.of(context);
    final apiBaseUrl = prefs.getString('apiBaseUrl');

    if (apiBaseUrl == null || apiBaseUrl.isEmpty) {
      navigator.pushReplacementNamed('/settings');
      return;
    }

    final token = prefs.getString('authToken');
    if (token != null && token.isNotEmpty) {
      // Here, you would typically validate the token against the API.
      // For this refactor, we'll assume the token is valid if it exists.
      // The ApiService will be instantiated with this token when a repository is created.
      navigator.pushReplacementNamed('/home');
    } else {
      navigator.pushReplacementNamed('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
