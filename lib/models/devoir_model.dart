class DevoirModel {
  final String matiere;
  final String consigne;
  final String date;

  DevoirModel({
    required this.matiere,
    required this.consigne,
    required this.date,
  });

  factory DevoirModel.fromJson(Map<String, dynamic> json) {
    return DevoirModel(
      matiere: json['matiere'],
      consigne: json['consigne'],
      date: json['date'],
    );
  }
}
