class Usuario {
  String id;
  String login;
  String email;
  String senha;

  Usuario({
    required this.id,
    required this.login,
    required this.email,
    required this.senha,
  });

  factory Usuario.fromJson(Map<String, dynamic> json) {
    return Usuario(
      id: json['id'],
      login: json['login'],
      email: json['email'],
      senha: json['senha'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'login': login,
      'email': email,
      'senha': senha,
    };
  }
}
