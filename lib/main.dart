import 'package:flutter/material.dart';
import 'pages/login_page.dart';
import 'pages/pessoa_list_page.dart';
import 'pages/pessoa_form_page.dart';
import 'models/pessoa.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cadastro de Pessoas',
      theme: ThemeData(
        primaryColor: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF5F5FB),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.grey),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),

      initialRoute: '/',
      routes: {
        '/': (context) => const LoginPage(),
        '/pessoas': (context) => const PessoaListPage(),
        '/pessoa-form': (context) {
          final args = ModalRoute.of(context)!.settings.arguments;
          if (args is Pessoa) {
            return PessoaFormPage(pessoa: args); // edição
          }
          return const PessoaFormPage(); // novo
        },
      },

      debugShowCheckedModeBanner: false,
    );
  }
}
