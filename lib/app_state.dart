import 'package:flutter/material.dart';
import 'package:appscolaire_rsn/models/user_model.dart';

class AppState extends ChangeNotifier {
  // Utilisateur connecté
  UserModel? _currentUser;
  bool _isAuthenticated = false;

  UserModel? get currentUser => _currentUser;
  bool get isAuthenticated => _isAuthenticated;

  // Thème choisi (clair par défaut)
  ThemeMode _themeMode = ThemeMode.light;
  ThemeMode get themeMode => _themeMode;

  /// Connexion utilisateur
  void login(UserModel user) {
    _currentUser = user;
    _isAuthenticated = true;
    notifyListeners();
  }

  /// Déconnexion utilisateur
  void logout() {
    _currentUser = null;
    _isAuthenticated = false;
    notifyListeners();
  }

  /// Changer le thème
  void toggleTheme() {
    _themeMode =
        _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }
}
