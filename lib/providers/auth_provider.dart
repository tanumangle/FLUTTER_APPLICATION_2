import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/local_storage.dart';

class AuthProvider extends ChangeNotifier {
  User? user;

  Future register(String email, String password) async {
    String encrypted = password.split('').reversed.join();
    user = User(email: email, password: encrypted);
    await LocalStorage.save('user', user!.toJson());
  }

  Future<bool> login(String email, String password) async {
    var data = await LocalStorage.get('user');
    if (data == null) return false;

    User stored = User.fromJson(data);
    String encrypted = password.split('').reversed.join();

    if (stored.email == email && stored.password == encrypted) {
      user = stored;
      return true;
    }
    return false;
  }
}