import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:appscolaire_rsn/viewmodels/timetable_viewmodel.dart';

class TimetableView extends StatelessWidget {
  final String studentId;

  TimetableView({required this.studentId});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<TimetableViewModel>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Emploi du temps")),
      body: vm.timetable.isEmpty
          ? Center(
              child: ElevatedButton(
                onPressed: () => vm.loadTimetable(studentId),
                child: Text("Charger emploi du temps"),
              ),
            )
          : ListView.builder(
              itemCount: vm.timetable.length,
              itemBuilder: (context, index) {
                final t = vm.timetable[index];
                return ListTile(
                  title: Text(t.matiere),
                  subtitle: Text("${t.jour} - ${t.heure}"),
                );
              },
            ),
    );
  }
}
