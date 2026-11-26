import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/app_user.dart';

class AuthException implements Exception {
  final String message;
  AuthException(this.message);
}

/// تسجيل دخول محلي (للمشروع الدراسي). المستخدمون محفوظون على الجهاز.
class AuthService {
  static const _usersKey = 'aoun_users';
  static const _sessionKey = 'aoun_session_user_id';

  static Future<List<AppUser>> _loadUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_usersKey) ?? [];
    return raw
        .map((s) => AppUser.fromJson(jsonDecode(s) as Map<String, dynamic>))
        .toList();
  }

  static Future<void> _saveUsers(List<AppUser> users) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
        _usersKey, users.map((u) => jsonEncode(u.toJson())).toList());
  }

  static Future<AppUser> register({
    required String name,
    required String phone,
    required String password,
    required String role,
  }) async {
    final users = await _loadUsers();
    if (users.any((u) => u.phone == phone)) {
      throw AuthException('رقم الجوال مسجل مسبقًا');
    }
    final user = AppUser(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: name,
      phone: phone,
      password: password,
      role: role,
    );
    users.add(user);
    await _saveUsers(users);
    await _setSession(user.id);
    return user;
  }

  static Future<AppUser> login(String phone, String password) async {
    final users = await _loadUsers();
    final matches =
        users.where((u) => u.phone == phone && u.password == password);
    if (matches.isEmpty) {
      throw AuthException('رقم الجوال أو كلمة المرور غير صحيحة');
    }
    await _setSession(matches.first.id);
    return matches.first;
  }

  static Future<AppUser?> currentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final id = prefs.getString(_sessionKey);
    if (id == null) return null;
    final users = await _loadUsers();
    for (final u in users) {
      if (u.id == id) return u;
    }
    return null;
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionKey);
  }

  static Future<void> _setSession(String id) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_sessionKey, id);
  }
}
