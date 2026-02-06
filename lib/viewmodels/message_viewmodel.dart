import 'package:flutter/material.dart';
import 'package:appscolaire_rsn/models/message_model.dart';
import 'package:appscolaire_rsn/core/services/api_service.dart';

class MessageViewModel extends ChangeNotifier {
  List<MessageModel> messages = [];

  Future<void> loadMessages(String studentId) async {
    final response = await ApiService().getData(ApiService.messagesUrl);
    messages = (response['messages'] as List)
        .where((m) => m['studentId'] == studentId)
        .map((json) => MessageModel.fromJson(json))
        .toList();
    notifyListeners();
  }
}
