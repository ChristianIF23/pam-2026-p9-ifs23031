import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String _adminEmail = 'admin@genremusik.com';
  static const String _adminPassword = 'admin123';

  static Future<Map<String, dynamic>> login(
    String email,
    String password,
  ) async {
    await Future.delayed(const Duration(milliseconds: 500));

    if (email == _adminEmail && password == _adminPassword) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', 'admin-token-12345');
      await prefs.setString('user_name', 'Admin');
      await prefs.setString('user_email', _adminEmail);

      return {
        'id': 1,
        'name': 'Admin',
        'email': _adminEmail,
        'token': 'admin-token-12345',
      };
    } else {
      throw Exception("Email atau password salah");
    }
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    await prefs.remove('user_name');
    await prefs.remove('user_email');
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  static Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }
}
