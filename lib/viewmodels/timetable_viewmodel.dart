import 'package:flutter/material.dart';
import 'package:appscolaire_rsn/models/timetable_model.dart';
import 'package:appscolaire_rsn/core/services/api_service.dart';

class TimetableViewModel extends ChangeNotifier {
  List<TimetableModel> timetable = [];

  Future<void> loadTimetable(String studentId) async {
    final response = await ApiService().getData(ApiService.timetableUrl);
    timetable = (response['timetable'] as List)
        .where((t) => t['studentId'] == studentId)
        .map((json) => TimetableModel.fromJson(json))
        .toList();
    notifyListeners();
  }
}
