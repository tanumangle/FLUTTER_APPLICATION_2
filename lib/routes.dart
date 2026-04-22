import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/home_screen.dart';
import 'screens/add_edit_book_screen.dart';

class Routes {
  static Map<String, WidgetBuilder> routes = {
    '/': (context) => LoginScreen(),
    '/register': (context) => RegisterScreen(),
    '/home': (context) => HomeScreen(),
    '/add': (context) => AddEditBookScreen(),
  };
}