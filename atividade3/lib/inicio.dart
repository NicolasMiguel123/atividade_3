import 'package:flutter/material.dart';

class Inicio extends StatefulWidget {
  const Inicio({super.key});

  @override
  State<Inicio> createState() => _InicioState();
}

class _InicioState extends State<Inicio> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _card("Passos hoje", "7.530 passos"),
            _card("Peso", "57 kg"),
            _card("Pressão arterial", "12/8"),
            _card("Próxima consulta", "10/06/2026"),
          ],
        ),
      ),
    );
  }

  Widget _card(String titulo, String valor) {
    return Card(
      child: ListTile(
        title: Text(titulo),
        subtitle: Text(valor),
      ),
    );
  }
}