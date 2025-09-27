import 'package:flutter/material.dart';
import 'menu.dart';

class ProyectoIndex extends StatelessWidget {
  const ProyectoIndex({super.key});

  final List<Map<String, dynamic>> modulos = const [
    {"title": "Notas Rápidas", "route": "/notas", "icon": Icons.edit_note, "color": Colors.orange},
    {"title": "Calculadora IMC", "route": "/imc", "icon": Icons.monitor_weight_outlined, "color": Colors.green},
    {"title": "Galería Local", "route": "/galeria", "icon": Icons.photo_library_outlined, "color": Colors.purple},
    {"title": "Juego Par o Impar", "route": "/parimpar", "icon": Icons.casino_outlined, "color": Colors.red},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("KIT OFFLINE - Panel Principal"),
        backgroundColor: Colors.blueGrey.shade900,
        foregroundColor: Colors.white,
        elevation: 10,
      ),
      drawer: const AppDrawer(),
      body: GridView.builder(
        padding: const EdgeInsets.all(15),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 250,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
          childAspectRatio: 1.2,
        ),
        itemCount: modulos.length,
        itemBuilder: (context, i) {
          final modulo = modulos[i];
          final color = modulo["color"] as Color;

          return InkWell(
            onTap: () => Navigator.pushNamed(context, modulo["route"] as String),
            borderRadius: BorderRadius.circular(15),
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        modulo["icon"] as IconData,
                        size: 30,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Text(
                      modulo["title"] as String,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey.shade900,
                      ),
                    ),
                    const Text(
                      'Acceder al módulo',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}