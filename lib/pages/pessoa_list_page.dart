import 'package:flutter/material.dart';
import '../models/pessoa.dart';
import '../services/pessoa_service.dart';
import 'login_page.dart';
import 'pessoa_form_page.dart';

class PessoaListPage extends StatefulWidget {
  const PessoaListPage({super.key});

  @override
  State<PessoaListPage> createState() => _PessoaListPageState();
}

class _PessoaListPageState extends State<PessoaListPage> {
  late Future<List<Pessoa>> pessoas;

  @override
  void initState() {
    super.initState();
    pessoas = PessoaService.getPessoas();
  }

  Future<void> refresh() async {
    setState(() {
      pessoas = PessoaService.getPessoas();
    });
    await pessoas;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text('Cadastro de Pessoas'),
        actions: [
          IconButton(
            tooltip: 'Sair',
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
                    (_) => false,
              );
            },
          ),
        ],
      ),
      backgroundColor: const Color(0xFFF5F5FB),
      body: FutureBuilder<List<Pessoa>>(
        future: pessoas,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Erro: ${snapshot.error}'));
          }

          final data = snapshot.data ?? [];
          if (data.isEmpty) {
            return const Center(child: Text('Nenhuma pessoa cadastrada'));
          }

          return RefreshIndicator(
            onRefresh: refresh,
            child: ListView.builder(
              padding: const EdgeInsets.all(8),
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: data.length,
              itemBuilder: (context, index) {
                final p = data[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Colors.blue,
                      child: Icon(Icons.person, color: Colors.white),
                    ),
                    title: Text(
                      p.nome,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text('${p.cpf}\n${p.telefone}'),
                    isThreeLine: true,
                    onTap: () async {
                      // Editar pessoa
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PessoaFormPage(pessoa: p),
                        ),
                      );
                      await refresh();
                    },
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: () async {
          // Nova pessoa
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const PessoaFormPage()),
          );
          await refresh();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
