class PaiementModel {
  final String studentId;
  final String libelle;
  final String statut;

  PaiementModel({
    required this.studentId,
    required this.libelle,
    required this.statut,
  });

  factory PaiementModel.fromJson(Map<String, dynamic> json) {
    return PaiementModel(
      studentId: json['studentId'],
      libelle: json['libelle'],
      statut: json['statut'],
    );
  }
}
