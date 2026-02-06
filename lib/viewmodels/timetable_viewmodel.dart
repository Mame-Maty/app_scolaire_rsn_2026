import 'package:flutter/material.dart';
import 'package:appscolaire_rsn/models/timetable_model.dart';
import 'package:appscolaire_rsn/core/services/api_service.dart';

class TimetableViewModel extends ChangeNotifier {
  List<TimetableModel> timetable = [];
  bool isLoading = false;
  String startDate = "02 Feb 2026";
  String endDate = "08 Feb 2026";

  Future<void> loadTimetable(String studentId) async {
    isLoading = true;
    notifyListeners();

    try {
      final response = await ApiService().getData(ApiService.timetableUrl);

      timetable = (response['timetable'] as List)
          .where((t) => t['studentId'] == studentId)
          .map((json) => TimetableModel.fromJson(json))
          .toList();

      startDate = response['startDate'] ?? startDate;
      endDate = response['endDate'] ?? endDate;
    } catch (e) {
      debugPrint("Erreur lors du chargement du timetable: $e");
    }

    isLoading = false;
    notifyListeners();
  }
}
