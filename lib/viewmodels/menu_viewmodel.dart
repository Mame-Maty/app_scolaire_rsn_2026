import 'package:flutter/material.dart';
import 'package:appscolaire_rsn/models/menu_model.dart';
import 'package:appscolaire_rsn/core/services/api_service.dart';

class MenuViewModel extends ChangeNotifier {
  List<MenuModel> menu = [];
  bool isLoading = false;
  String startDate = "02 Feb 2026";
  String endDate = "08 Feb 2026";

  Future<void> loadMenu() async {
    isLoading = true;
    notifyListeners();

    try {
      final response = await ApiService().getData(ApiService.menuUrl);

      //  on prend tout le menu
      menu = (response['menu'] as List)
          .map((json) => MenuModel.fromJson(json))
          .toList();

      startDate = response['startDate'] ?? startDate;
      endDate = response['endDate'] ?? endDate;
    } catch (e) {
      debugPrint("Erreur lors du chargement du menu: $e");
    }

    isLoading = false;
    notifyListeners();
  }
}
