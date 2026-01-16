import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TokenContext with ChangeNotifier {
  String token = "";

  void setToken(t) {
    SharedPreferences.getInstance().then((prefs) {
      prefs.setString("token", t);
    });
    token = t;
    notifyListeners();
  }

  void logout() {
    SharedPreferences.getInstance().then((prefs) {
      prefs.remove("token");
    });
    token = "";
    notifyListeners();
  }

  bool isLoggedIn() {
    return token != "";
  }
}
