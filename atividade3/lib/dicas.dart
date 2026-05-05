import 'package:flutter/material.dart';

class Dicas extends StatelessWidget {
  const Dicas({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Buscar dicas...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),

          Expanded(
            child: ListView(
              children: [
                _card("Beba água", "Tome pelo menos 2L por dia"),
                _card("Exercício", "Treine pelo menos 3x por semana"),
                _card("Sono", "Durma 7-8 horas por noite"),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _card(String titulo, String desc) {
    return Card(
      child: ListTile(
        leading: Icon(Icons.favorite),
        title: Text(titulo),
        subtitle: Text(desc),
      ),
    );
  }
}