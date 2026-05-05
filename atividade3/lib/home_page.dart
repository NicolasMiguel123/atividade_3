import 'package:flutter/material.dart';
import 'inicio.dart';
import 'monitoramento.dart';
import 'dicas.dart';
import 'perfil.dart';
 
class HomePage extends StatefulWidget {
  const HomePage({super.key});
 
  @override
  State<HomePage> createState() => _HomePageState();
}
 
class _HomePageState extends State<HomePage> {
  int indexAtual = 0;
 
  final List<String> _titulos = [
    "Saúde em Dia",
    "Monitoramento",
    "Dicas de Saúde",
    "Perfil",
  ];
 
  final paginas = const [
    Inicio(),
    Monitoramento(),
    Dicas(),
    Perfil(),
  ];
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titulos[indexAtual]),
        centerTitle: false,
      ),
 
      floatingActionButton: indexAtual == 0
          ? FloatingActionButton(
              onPressed: () {},
              child: const Icon(Icons.add),
            )
          : null,
 
      body: paginas[indexAtual],
 
      bottomNavigationBar: NavigationBar(
        selectedIndex: indexAtual,
        onDestinationSelected: (index) {
          setState(() {
            indexAtual = index;
          });
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: "Início"),
          NavigationDestination(
              icon: Icon(Icons.bar_chart), label: "Monitoramento"),
          NavigationDestination(
              icon: Icon(Icons.favorite), label: "Dicas"),
          NavigationDestination(icon: Icon(Icons.person), label: "Perfil"),
        ],
      ),
    );
  }
}