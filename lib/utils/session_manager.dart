class UserModel {
  final String userId;
  final String name;
  final String email;
  final String role;

  UserModel(
      {required this.userId, required this.name, required this.email, required this.role});

  // Serialization: Convert JSON Map to Dart Object
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      userId: json['user_id'].toString(),
      name: json['name'],
      email: json['email'],
      role: json['role'],
    );
  }

  // Deserialization: Convert Dart Object to JSON Map
  Map<String, dynamic> toJson() =>
      {
        'user_id': userId,
        'name': name,
        'email': email,
        'role': role,
      };
}import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';

class SessionManager {
  static const String keyUserData = "user_data";
  static const String keyIsLoggedIn = "is_logged_in";
  static const String keyAppNotifications = "app_notifications_enabled";

  static Future<void> saveUser(Map<String, dynamic> userMap) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(keyUserData, jsonEncode(userMap));
    await prefs.setBool(keyIsLoggedIn, true);
  }

  static Future<UserData?> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userStr = prefs.getString(keyUserData);
    if (userStr != null) {
      return UserData.fromJson(jsonDecode(userStr));
    }
    return null;
  }

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(keyIsLoggedIn) ?? false;
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  static Future<void> setAppNotificationsEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(keyAppNotifications, enabled);
  }

  static Future<bool> isAppNotificationsEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(keyAppNotifications) ?? true;
  }
}
