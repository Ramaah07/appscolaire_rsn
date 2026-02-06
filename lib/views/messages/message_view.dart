import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:appscolaire_rsn/viewmodels/message_viewmodel.dart';

class MessageView extends StatelessWidget {
  final String studentId;

  MessageView({required this.studentId});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<MessageViewModel>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Messages de l'administration")),
      body: vm.messages.isEmpty
          ? Center(
              child: ElevatedButton(
                onPressed: () => vm.loadMessages(studentId),
                child: Text("Charger les messages"),
              ),
            )
          : ListView.builder(
              itemCount: vm.messages.length,
              itemBuilder: (context, index) {
                final msg = vm.messages[index];
                return Card(
                  margin: EdgeInsets.all(8),
                  child: ListTile(
                    title: Text(msg.expediteur),
                    subtitle: Text("${msg.contenu}\nDate: ${msg.dateMessage}"),
                  ),
                );
              },
            ),
    );
  }
}
