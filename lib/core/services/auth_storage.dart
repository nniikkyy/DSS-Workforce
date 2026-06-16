import 'package:shared_preferences/shared_preferences.dart';

class AuthStorage {
  static const String _rememberKey = 'remember_login';
  static const String _loggedInKey = 'logged_in';

  static Future<bool> shouldOpenDashboard() async {
    final prefs = await SharedPreferences.getInstance();
    final remembered = prefs.getBool(_rememberKey) ?? false;
    final loggedIn = prefs.getBool(_loggedInKey) ?? false;
    return remembered && loggedIn;
  }

  static Future<void> saveSession({required bool remember}) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_rememberKey, remember);
    await prefs.setBool(_loggedInKey, true);
  }

  static Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_rememberKey);
    await prefs.remove(_loggedInKey);
  }
}
