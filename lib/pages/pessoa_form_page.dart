import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/pessoa.dart';
import '../services/pessoa_service.dart';

class PessoaFormPage extends StatefulWidget {
  final Pessoa? pessoa;
  const PessoaFormPage({super.key, this.pessoa});

  @override
  State<PessoaFormPage> createState() => _PessoaFormPageState();
}

class _PessoaFormPageState extends State<PessoaFormPage> {
  final _formKey = GlobalKey<FormState>();
  final nomeController = TextEditingController();
  final cpfController = TextEditingController();
  final telefoneController = TextEditingController();

  bool _salvando = false;

  bool get isEdit => widget.pessoa != null;

  @override
  void initState() {
    super.initState();
    if (isEdit) {
      nomeController.text = widget.pessoa!.nome;
      cpfController.text = widget.pessoa!.cpf;
      telefoneController.text = widget.pessoa!.telefone;
    }
  }

  @override
  void dispose() {
    nomeController.dispose();
    cpfController.dispose();
    telefoneController.dispose();
    super.dispose();
  }

  String _onlyDigits(String v) => v.replaceAll(RegExp(r'\D'), '');

  Future<void> _onSalvar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _salvando = true);

    final pessoa = Pessoa(
      id: widget.pessoa?.id ?? '',
      nome: nomeController.text.trim(),
      cpf: _onlyDigits(cpfController.text),
      telefone: _onlyDigits(telefoneController.text),
    );

    try {
      if (isEdit) {
        await PessoaService.updatePessoa(pessoa);
      } else {
        await PessoaService.addPessoa(pessoa);
      }
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Erro ao salvar: $e')));
      }
    } finally {
      if (mounted) setState(() => _salvando = false);
    }
  }

  Future<void> _onExcluir() async {
    if (!isEdit) return;

    final confirmar = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Excluir pessoa'),
        content: const Text('Tem certeza que deseja excluir esta pessoa?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancelar')),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Excluir')),
        ],
      ),
    );

    if (confirmar != true) return;

    try {
      await PessoaService.deletePessoa(widget.pessoa!.id);
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Erro ao excluir: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5FB),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Container(
            width: 360,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 4))],
            ),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Text(
                    isEdit ? 'Editar Pessoa' : 'Cadastro de Pessoa',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                  const SizedBox(height: 20),

                  TextFormField(
                    controller: nomeController,
                    decoration: const InputDecoration(
                      labelText: 'Nome',
                      border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? 'Informe o nome'
                        : null,
                  ),
                  const SizedBox(height: 12),

                  TextFormField(
                    controller: cpfController,
                    decoration: const InputDecoration(
                      labelText: 'CPF',
                      border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    validator: (v) {
                      final d = _onlyDigits(v ?? '');
                      if (d.isEmpty) return 'Informe o CPF';
                      if (d.length != 11) return 'CPF deve ter 11 dígitos';
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),

                  TextFormField(
                    controller: telefoneController,
                    decoration: const InputDecoration(
                      labelText: 'Telefone',
                      border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    keyboardType: TextInputType.phone,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    validator: (v) {
                      final d = _onlyDigits(v ?? '');
                      if (d.isEmpty) return 'Informe o telefone';
                      if (d.length < 10) return 'Telefone inválido';
                      return null;
                    },
                  ),
                  const SizedBox(height: 24),

                  Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 48,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: _salvando ? null : _onSalvar,
                            child: _salvando
                                ? const CircularProgressIndicator(color: Colors.white)
                                : const Text('Salvar'),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      if (isEdit)
                        Expanded(
                          child: SizedBox(
                            height: 48,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onPressed: _onExcluir,
                              child: const Text('Excluir'),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
