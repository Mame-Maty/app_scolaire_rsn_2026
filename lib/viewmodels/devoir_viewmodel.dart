import 'package:flutter/material.dart';
import 'package:appscolaire_rsn/models/devoir_model.dart';
import 'package:appscolaire_rsn/core/services/api_service.dart';

class DevoirViewModel extends ChangeNotifier {
  List<DevoirModel> devoirs = [];

  Future<void> loadDevoirs(String studentId) async {
    final response = await ApiService().getData(ApiService.devoirsUrl);
    devoirs = (response['devoirs'] as List)
        .where((d) => d['studentId'] == studentId)
        .map((json) => DevoirModel.fromJson(json))
        .toList();
    notifyListeners();
  }
}
