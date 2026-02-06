import 'package:flutter/material.dart';
import 'package:appscolaire_rsn/models/menu_model.dart';
import 'package:appscolaire_rsn/core/services/api_service.dart';

class MenuViewModel extends ChangeNotifier {
  MenuModel? menu;

  Future<void> loadMenu() async {
    final response = await ApiService().getData(ApiService.menuUrl);
    menu = MenuModel.fromJson(response);
    notifyListeners();
  }
}
