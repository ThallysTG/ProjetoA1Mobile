import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pessoa.dart';

class PessoaService {
  static const String baseUrl = 'https://68f318cefd14a9fcc427c9c7.mockapi.io/pessoas';

  static Map<String, String> get _headers => {
    'Content-Type': 'application/json',
  };

  static Future<List<Pessoa>> getPessoas() async {
    try {
      final uri = Uri.parse(baseUrl);
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        final body = response.body;
        final List data = jsonDecode(body) as List;
        return data.map((e) => Pessoa.fromJson(e)).toList();
      } else {
        throw Exception(
            'GET ${response.statusCode}: ${response.reasonPhrase} → ${response.body}');
      }
    } catch (e) {
      throw Exception('Falha no GET $baseUrl → $e');
    }
  }

  static Future<Pessoa> getPessoaById(String id) async {
    try {
      final uri = Uri.parse('$baseUrl/$id');
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        return Pessoa.fromJson(jsonDecode(response.body));
      } else {
        throw Exception(
            'GET/id ${response.statusCode}: ${response.reasonPhrase} → ${response.body}');
      }
    } catch (e) {
      throw Exception('Falha no GET $baseUrl/$id → $e');
    }
  }

  static Future<void> addPessoa(Pessoa p) async {
    try {
      final uri = Uri.parse(baseUrl);
      final response = await http.post(
        uri,
        headers: _headers,
        body: jsonEncode(p.toJson()),
      );
      if (response.statusCode != 201 && response.statusCode != 200) {
        throw Exception(
            'POST ${response.statusCode}: ${response.reasonPhrase} → ${response.body}');
      }
    } catch (e) {
      throw Exception('Falha no POST $baseUrl → $e');
    }
  }

  static Future<void> updatePessoa(Pessoa p) async {
    try {
      final uri = Uri.parse('$baseUrl/${p.id}');
      final response = await http.put(
        uri,
        headers: _headers,
        body: jsonEncode(p.toJson()),
      );
      if (response.statusCode != 200) {
        throw Exception(
            'PUT ${response.statusCode}: ${response.reasonPhrase} → ${response.body}');
      }
    } catch (e) {
      throw Exception('Falha no PUT $baseUrl/${p.id} → $e');
    }
  }

  static Future<void> deletePessoa(String id) async {
    try {
      final uri = Uri.parse('$baseUrl/$id');
      final response = await http.delete(uri);
      if (response.statusCode != 200) {
        throw Exception(
            'DELETE ${response.statusCode}: ${response.reasonPhrase} → ${response.body}');
      }
    } catch (e) {
      throw Exception('Falha no DELETE $baseUrl/$id → $e');
    }
  }
}
