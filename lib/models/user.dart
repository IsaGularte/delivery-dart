// lib/models/user.dart

class User {
  // CORREÇÃO: Mudamos de 'int' para 'String'
  final String id;
  final String name;
  final String email;
  // A API não envia 'avatar', então vamos remover ou comentar por enquanto
  // final String avatar;

  User({
    required this.id,
    required this.name,
    required this.email,
    // required this.avatar,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      // A API não envia 'avatar', então não tentamos lê-lo
      // avatar: json['avatar'], 
    );
  }
}