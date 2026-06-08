import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class UsuariosPage extends StatefulWidget {
  const UsuariosPage({super.key});

  @override
  State<UsuariosPage> createState() => _UsuariosPageState();
}

class _UsuariosPageState extends State<UsuariosPage> {
  List usuarios = [];

  @override
  void initState() {
    super.initState();
    buscarUsuarios();
  }

  Future<void> buscarUsuarios() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/users'),
    );

    final data = jsonDecode(response.body);

    setState(() {
      usuarios = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Usuários API'),
      ),
     body: ListView.builder(

  itemCount: usuarios.length,

  itemBuilder: (context, index) {

    final usuario = usuarios[index];

    return ListTile(

      leading: CircleAvatar(
        child: Text(
          usuario['name'][0],
        ),
      ),

      title: Text(
        usuario['name'],
      ),

      subtitle: Text(
        usuario['email'],
      ),
    );
  },
),
    );
  }
}