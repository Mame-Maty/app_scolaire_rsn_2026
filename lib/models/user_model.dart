class UserModel {
  final String id;
  final String nom;
  final String email;
  final String role;
  final String classe;
  final String password; 

  UserModel({
    required this.id,
    required this.nom,
    required this.email,
    required this.role,
    required this.classe,
    required this.password,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ,
      nom: json['nom'] ,
      email: json['email'] ,
      role: json['role'] ,
      classe: json['classe'] ,
      password: json['password'] , 
    );
  }
}
