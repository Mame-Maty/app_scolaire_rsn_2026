import 'package:flutter/material.dart';
import 'package:appscolaire_rsn/models/user_model.dart';
import 'package:appscolaire_rsn/core/services/api_service.dart';

class AuthViewModel extends ChangeNotifier {
  UserModel? _user;
  bool _isAuthenticated = false;

  UserModel? get user => _user;
  bool get isAuthenticated => _isAuthenticated;

  // Connexion utilisateur
  Future<bool> login(String email, String password) async {
    try {
      // Récupération des utilisateurs depuis l'API 
      final response = await ApiService().getData(ApiService.usersUrl);

      // On suppose que l'API renvoie {"users": [...]}
      final users = (response['users'] as List)
          .map((json) => UserModel.fromJson(json))
          .toList();

      // Vérification email + mot de passe
      final matchedUser = users.firstWhere(
        (u) => u.email == email && password == "1234",
        orElse: () => UserModel(
          id: "",
          nom: "",
          email: "",
          role: "",
          classe: "",
          password: "",
        ),
      );

      if (matchedUser.id.isNotEmpty) {
        _user = matchedUser;
        _isAuthenticated = true;
        notifyListeners();
        return true;
      } else {
        return false;
      }
    } catch (e) {
      print("Erreur login: $e");
      return false;
    }
  }

  // Déconnexion utilisateur
  void logout() {
    _user = null;
    _isAuthenticated = false;
    notifyListeners();
  }
}
