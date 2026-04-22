import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class LocalStorage {
  // ✅ USER SAVE (already used in auth)
  static Future<void> save(String key, Map<String, dynamic> value) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(key, jsonEncode(value));
  }

  // ✅ USER GET
  static Future<Map<String, dynamic>?> get(String key) async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(key);

    if (data == null) return null;
    return jsonDecode(data);
  }

  // ✅ BOOKS SAVE
  static Future<void> saveBooks(List books) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('books', jsonEncode(books));
  }

  // ✅ BOOKS GET
  static Future<List> getBooks() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('books');

    if (data == null) return [];
    return jsonDecode(data);
  }
}