import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  
  static const String usersUrl = "https://api.mocki.io/v2/jx78lx0b/users";
  static const String menuUrl = "https://api.mocki.io/v2/jx78lx0b/menu";
  static const String timetableUrl = "https://api.mocki.io/v2/jx78lx0b/timetable";
  static const String devoirsUrl = "https://api.mocki.io/v2/jx78lx0b/devoirs";
  static const String messagesUrl = "https://api.mocki.io/v2/jx78lx0b/messages";
  static const String paiementsUrl = "https://api.mocki.io/v2/jx78lx0b/paiements";

  /// Méthode générique pour récupérer des données depuis une URL complète
  Future<dynamic> getData(String fullUrl) async {
    final response = await http.get(Uri.parse(fullUrl));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Erreur API : ${response.statusCode}");
    }
  }

  // Méthode générique pour envoyer des données (POST)
  Future<dynamic> postData(String fullUrl, Map<String, dynamic> data) async {
    final response = await http.post(
      Uri.parse(fullUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(data),
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Erreur API : ${response.statusCode}");
    }
  }
}
