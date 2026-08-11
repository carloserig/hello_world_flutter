import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {

  const HomePage({ super.key });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
   var nome = 'Não Informado';
   @override
   Widget build(BuildContext context) {
       return Scaffold(
           appBar: AppBar(title: const Text('Home Page'),
           centerTitle: true,
           ),
           body: Center(
             child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Seja bem vindo, $nome'),
                Text(''),
                ElevatedButton(onPressed: () {
                  setState(() {
                   nome = 'Carlos'; 
                  });
                }, child: Text('Pressione aqui'))
              ],
             ),
           ),
       );
  }
}