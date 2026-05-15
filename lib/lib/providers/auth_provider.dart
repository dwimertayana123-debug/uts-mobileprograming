import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  bool isLoggedIn = false;

  void login(String email, String password) {
    if (email == "admin@gmail.com" && password == "123456") {
      isLoggedIn = true;
      notifyListeners();
    }
  }

  void logout() {
    isLoggedIn = false;
    notifyListeners();
  }
}