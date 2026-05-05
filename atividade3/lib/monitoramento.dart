import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class Monitoramento extends StatelessWidget {
  const Monitoramento({super.key});

  @override
  Widget build(BuildContext context) {
    final List<PesoData> dados = [
      PesoData("01/06", 55),
      PesoData("02/06", 56),
      PesoData("03/06", 57),
      PesoData("04/06", 57.5),
      PesoData("05/06", 58),
    ];

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Evolução do Peso",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 250,
            child: SfCartesianChart(
              primaryXAxis: const CategoryAxis(),
              series: <CartesianSeries<PesoData, String>>[
                LineSeries<PesoData, String>(
                  dataSource: dados,
                  xValueMapper: (PesoData data, _) => data.dia,
                  yValueMapper: (PesoData data, _) => data.peso,
                  markerSettings: const MarkerSettings(isVisible: true),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            "Registros",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView(
              children: [
                _card("01/06", "Peso", "55kg"),
                _card("02/06", "Peso", "56kg"),
                _card("03/06", "Peso", "57kg"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  
  Widget _card(String data, String tipo, String valor) {
    return Card(
      child: ListTile(
        title: Text("$tipo - $valor"),
        subtitle: Text("Data: $data"),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(onPressed: () {}, icon: const Icon(Icons.edit)),
            IconButton(onPressed: () {}, icon: const Icon(Icons.delete)),
          ],
        ),
      ),
    );
  }
}

class PesoData {
  final String dia;
  final double peso;

  PesoData(this.dia, this.peso);
}