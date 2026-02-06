class MenuModel {
  final String plat;
  final String dessert;

  MenuModel({required this.plat, required this.dessert});

  factory MenuModel.fromJson(Map<String, dynamic> json) {
    return MenuModel(
      plat: json['plat'],
      dessert: json['dessert'],
    );
  }
}
