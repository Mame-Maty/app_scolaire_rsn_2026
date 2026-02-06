class MessageModel {
  final String studentId;
  final String expediteur;
  final String contenu;
  final String dateMessage;

  MessageModel({
    required this.studentId,
    required this.expediteur,
    required this.contenu,
    required this.dateMessage,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return MessageModel(
      studentId: json['studentId'],
      expediteur: json['expediteur'],
      contenu: json['contenu'],
      dateMessage: json['dateMessage'],
    );
  }
}
