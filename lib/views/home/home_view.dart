import 'package:flutter/material.dart';
import 'package:appscolaire_rsn/views/menu/menu_view.dart';
import 'package:appscolaire_rsn/views/timetable/timetable_view.dart';
import 'package:appscolaire_rsn/views/devoirs/devoir_view.dart';
import 'package:appscolaire_rsn/views/messages/message_view.dart';
import 'package:appscolaire_rsn/views/paiements/paiement_view.dart';

class HomeView extends StatelessWidget {
  final String studentId;

  HomeView({required this.studentId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Accueil")),
      body: ListView(
        children: [
          ListTile(
            title: Text("Menu cantine"),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => MenuView()),
            ),
          ),
          ListTile(
            title: Text("Emploi du temps"),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => TimetableView(studentId: studentId),
              ),
            ),
          ),
          ListTile(
            title: Text("Devoirs"),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => DevoirView(studentId: studentId),
              ),
            ),
          ),
          ListTile(
            title: Text("Messages"),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => MessageView(studentId: studentId),
              ),
            ),
          ),
          ListTile(
            title: Text("Paiements"),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => PaiementView(studentId: studentId),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
