class Pessoa {
  String id;
  String nome;
  String cpf;
  String telefone;

  Pessoa({
    required this.id,
    required this.nome,
    required this.cpf,
    required this.telefone,
  });

  factory Pessoa.fromJson(Map<String, dynamic> json) {
    return Pessoa(
      id: json['id'].toString(),
      nome: json['nome'] ?? '',
      cpf: json['cpf'] ?? '',
      telefone: json['telefone'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nome': nome,
      'cpf': cpf,
      'telefone': telefone,
    };
  }
}
