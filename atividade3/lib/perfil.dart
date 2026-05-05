import 'package:flutter/material.dart';

class Perfil extends StatelessWidget {
  const Perfil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _item("Nome", "Nicolas"),
            _item("Idade", "18"),
            _item("Peso", "57 kg"),
            _item("Altura", "1.70 m"),
          ],
        ),
      ),
    );
  }

  Widget _item(String titulo, String valor) {
    return ListTile(
      title: Text(titulo),
      subtitle: Text(valor),
      trailing: IconButton(
        icon: Icon(Icons.edit),
        onPressed: () {},
      ),
    );
  }
}