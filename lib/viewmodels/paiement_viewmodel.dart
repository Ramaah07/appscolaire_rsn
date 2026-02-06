import 'package:flutter/material.dart';
import 'package:appscolaire_rsn/models/paiement_model.dart';
import 'package:appscolaire_rsn/core/services/api_service.dart';

class PaiementViewModel extends ChangeNotifier {
  List<PaiementModel> paiements = [];

  Future<void> loadPaiements(String studentId) async {
    final response = await ApiService().getData(ApiService.paiementsUrl);
    paiements = (response['paiements'] as List)
        .where((p) => p['studentId'] == studentId)
        .map((json) => PaiementModel.fromJson(json))
        .toList();
    notifyListeners();
  }
}
