import 'package:flutter/material.dart';

class CadastroPage extends StatefulWidget {

  const CadastroPage({ super.key });

  @override
  State<CadastroPage> createState() => _CadastroPageState();
}

class _CadastroPageState extends State<CadastroPage> {

  var nome = 'Não Informado';
  var idade = 0;

  final nomeController = TextEditingController();
  final idadeController = TextEditingController();
  final nomeFocusNode = FocusNode();

   @override
   Widget build(BuildContext context) {
       return Scaffold(
           appBar: AppBar(title: const Text('Cadastro de Pessoas'),),
           body: Padding(
             padding: const EdgeInsets.all(16.0),
             child: Center(
              child: Column(
                children: [
                  TextField(
                    controller: nomeController,
                    focusNode: nomeFocusNode,
                    decoration: const InputDecoration(
                      labelText: 'Digite seu nome',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  Text(''),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0, 8, 0, 0),
                    child: TextField(
                      controller: idadeController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Digite sua idade',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  Text(''),
                  ElevatedButton(onPressed: () {
                    setState(() {
                      nome = nomeController.text;
                      idade = int.parse(idadeController.text);
             
                      showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: const Text('Dados cadastrados'),
                          content: Text(
                            'Nome: $nome\n'
                            'Idade: $idade anos',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                                nomeController.clear();
                                idadeController.clear();
                                nome = '';
                                idade = 0;
                                nomeFocusNode.requestFocus();
                              },
                              child: const Text('OK'),
                            ),
                          ],
                        );
                      },
                      );
                    });
                  }, child: Text('Salvar'),),
                ],
              ),
             ),
           ),
       );
  }
}