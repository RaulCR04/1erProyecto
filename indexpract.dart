import 'package:flutter/material.dart';
import 'menu.dart';

class PracticasIndex extends StatelessWidget {
  const PracticasIndex({super.key});

  final List<Map<String, dynamic>> practicas = const [
    {"title": "Práctica 1", "route": "/p1", "icon": Icons.list_alt, "color": Colors.indigo},
    {"title": "Práctica 2", "route": "/p2", "icon": Icons.add_circle, "color": Colors.teal},
    {"title": "Práctica 3", "route": "/p3", "icon": Icons.app_registration, "color": Colors.deepPurple},
    {"title": "Práctica 4", "route": "/p4", "icon": Icons.casino, "color": Colors.blueGrey},
    {"title": "Ajustes", "route": "/ajustes", "icon": Icons.settings, "color": Colors.grey},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Índice de Prácticas 🚀"),
        backgroundColor: Colors.blue.shade900,
        foregroundColor: Colors.white,
        elevation: 10,
      ),
      drawer: const AppDrawer(),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 200,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.0,
        ),
        itemCount: practicas.length,
        itemBuilder: (context, i) {
          final practica = practicas[i];
          final color = practica["color"] as Color;

          return InkWell(
            onTap: () => Navigator.pushNamed(context, practica["route"] as String),
            borderRadius: BorderRadius.circular(15),
            child: Card(
              elevation: 6,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              color: color.withAlpha(242),
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      practica["icon"] as IconData,
                      size: 48,
                      color: Colors.white,
                    ),
                    const SizedBox(height: 15),
                    Text(
                      practica["title"] as String,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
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