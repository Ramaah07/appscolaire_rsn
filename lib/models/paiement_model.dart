class PaiementModel {
  final String motif;
  final double montant;
  final String datePaiement;
  final String status;

  PaiementModel({
    required this.motif,
    required this.montant,
    required this.datePaiement,
    required this.status,
  });

  factory PaiementModel.fromJson(Map<String, dynamic> json) {
    return PaiementModel(
      motif: json['motif'],
      montant: double.parse(json['montant'].toString()),
      datePaiement: json['datePaiement'],
      status: json['status'],
    );
  }
}
