import 'package:flutter/material.dart';
import '../models/usuario.dart';
import '../services/usuario_service.dart';
import 'login_page.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();
  final loginController = TextEditingController();
  final emailController = TextEditingController();
  final senhaController = TextEditingController();
  final confirmarController = TextEditingController();

  void cadastrar() async {
    if (!_formKey.currentState!.validate()) return;
    if (senhaController.text != confirmarController.text) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('As senhas não coincidem')));
      return;
    }

    final novo = Usuario(
      id: '',
      login: loginController.text,
      email: emailController.text,
      senha: senhaController.text,
    );
    await UsuarioService.addUsuario(novo);

    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Cadastro realizado!')));

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const Text('Cadastro de Usuário',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                TextFormField(
                  controller: loginController,
                  decoration: const InputDecoration(labelText: 'Usuário'),
                  validator: (v) => v!.isEmpty ? 'Informe o usuário' : null,
                ),
                TextFormField(
                  controller: emailController,
                  decoration: const InputDecoration(labelText: 'E-mail'),
                  validator: (v) => v!.isEmpty ? 'Informe o e-mail' : null,
                ),
                TextFormField(
                  controller: senhaController,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: 'Senha'),
                  validator: (v) => v!.isEmpty ? 'Informe a senha' : null,
                ),
                TextFormField(
                  controller: confirmarController,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: 'Confirmar senha'),
                  validator: (v) => v!.isEmpty ? 'Confirme a senha' : null,
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: cadastrar,
                  child: const Text('Cadastrar'),
                ),
                const SizedBox(height: 10),
                TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginPage()),
                    );
                  },
                  child: const Text('Já tem uma conta? Login'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
