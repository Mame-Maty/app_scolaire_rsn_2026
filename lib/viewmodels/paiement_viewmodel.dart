import 'package:flutter/material.dart';
import 'package:appscolaire_rsn/models/paiement_model.dart';
import 'package:appscolaire_rsn/core/services/api_service.dart';

class PaiementViewModel extends ChangeNotifier {
  List<PaiementModel> paiements = [];
  bool isLoading = false;

  Future<void> loadPaiements(String studentId) async {
    isLoading = true;
    notifyListeners();

    try {
      final response = await ApiService().getData(ApiService.paiementsUrl);

      paiements = (response['paiements'] as List)
          .map((json) => PaiementModel.fromJson(json))
          .where((paiement) => paiement.studentId == studentId)
          .toList();
    } catch (e) {
      debugPrint("Erreur paiements: $e");
    }

    isLoading = false;
    notifyListeners();
  }
}
