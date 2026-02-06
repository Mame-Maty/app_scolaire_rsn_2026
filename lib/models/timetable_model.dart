class TimetableModel {
  final String jour;
  final String matiere;
  final String heure;

  TimetableModel({
    required this.jour,
    required this.matiere,
    required this.heure,
  });

  factory TimetableModel.fromJson(Map<String, dynamic> json) {
    return TimetableModel(
      jour: json['jour'],
      matiere: json['matiere'],
      heure: json['heure'],
    );
  }
}
