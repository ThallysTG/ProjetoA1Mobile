import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/usuario.dart';

class UsuarioService {
  static const String baseUrl = 'https://68f318cefd14a9fcc427c9c7.mockapi.io/users';

  static Future<void> addUsuario(Usuario u) async {
    await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(u.toJson()),
    );
  }

  static Future<Usuario?> autenticar(String login, String senha) async {
    final response = await http.get(Uri.parse('$baseUrl?login=$login'));
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      if (data.isNotEmpty && data[0]['senha'] == senha) {
        return Usuario.fromJson(data[0]);
      }
    }
    return null;
  }
}
