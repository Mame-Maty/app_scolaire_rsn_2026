import 'package:flutter/material.dart';
import 'package:appscolaire_rsn/models/message_model.dart';
import 'package:appscolaire_rsn/core/services/api_service.dart';

class MessageViewModel extends ChangeNotifier {
  List<MessageModel> messages = [];

  // Charger les messages depuis l'API
  Future<void> loadMessages(String studentId) async {
    final response = await ApiService().getData(ApiService.messagesUrl);
    messages = (response['messages'] as List)
        .where((m) => m['studentId'] == studentId)
        .map((json) => MessageModel.fromJson(json))
        .toList();
    notifyListeners();
  }

  // Envoyer un nouveau message
  Future<void> sendMessage(String studentId, String contenu) async {
    // 1. Créer un objet message local
    final newMsg = MessageModel(
      studentId: studentId,
      expediteur: "Élève", // ou authVM.user?.nom si tu veux
      contenu: contenu,
      dateMessage: DateTime.now().toIso8601String(),
    );

    // 2. Ajouter directement à la liste pour mise à jour instantanée
    messages.add(newMsg);
    notifyListeners();

    // 3. Envoyer vers ton API
    await ApiService().postData(ApiService.messagesUrl, {
      "studentId": studentId,
      "expediteur": newMsg.expediteur,
      "contenu": newMsg.contenu,
      "dateMessage": newMsg.dateMessage,
    });
  }
}
