import 'package:flutter/material.dart';
import 'contador_page.dart';
import 'nome_page.dart';
// depois vamos criar essa:
import 'usuarios_page.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  void abrirTela(BuildContext context, Widget tela) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => tela,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Semana 4 - Flutter',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                abrirTela(context, const ContadorPage());
              },
              child: const Text('Abrir Contador'),
            ),

            const SizedBox(height: 12),

            ElevatedButton(
              onPressed: () {
                abrirTela(context, const NomePage());
              },
              child: const Text('Abrir Input Nome'),
            ),

            const SizedBox(height: 12),

            ElevatedButton(
              onPressed: () {
                abrirTela(context, const UsuariosPage());
              },
              child: const Text('Abrir API Usuários'),
            ),
          ],
        ),
      ),
    );
  }
}