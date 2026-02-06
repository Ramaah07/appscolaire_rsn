class UserModel {
  final String id;
  final String nom;
  final String email;
  final String role;
  final String classe;

  UserModel({
    required this.id,
    required this.nom,
    required this.email,
    required this.role,
    required this.classe,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      nom: json['nom'],
      email: json['email'],
      role: json['role'],
      classe: json['classe'],
    );
  }
}
