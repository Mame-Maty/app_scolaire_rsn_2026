class MenuModel {
  final String jour;
  final String plat;
  final String dessert;

  MenuModel({required this.jour, required this.plat, required this.dessert});

  factory MenuModel.fromJson(Map<String, dynamic> json) {
    return MenuModel(
      jour: json['jour'],
      plat: json['plat'],
      dessert: json['dessert'],
    );
  }
}
