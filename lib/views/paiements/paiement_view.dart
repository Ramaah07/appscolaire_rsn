import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:appscolaire_rsn/viewmodels/paiement_viewmodel.dart';

class PaiementView extends StatelessWidget {
  final String studentId;

  PaiementView({required this.studentId});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<PaiementViewModel>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Paiements")),
      body: vm.paiements.isEmpty
          ? Center(
              child: ElevatedButton(
                onPressed: () => vm.loadPaiements(studentId),
                child: Text("Charger les paiements"),
              ),
            )
          : ListView.builder(
              itemCount: vm.paiements.length,
              itemBuilder: (context, index) {
                final p = vm.paiements[index];
                return Card(
                  margin: EdgeInsets.all(8),
                  child: ListTile(
                    title: Text("${p.motif} - ${p.montant} FCFA"),
                    subtitle: Text(
                      "Date: ${p.datePaiement}\nStatut: ${p.status}",
                    ),
                  ),
                );
              },
            ),
    );
  }
}
