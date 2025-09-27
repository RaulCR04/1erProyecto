import 'package:flutter/material.dart';
import 'menu.dart';

// El nombre ahora es UpperCamelCase
class Pantalla1 extends StatefulWidget {
  const Pantalla1({super.key});

  @override
  // Ahora devuelve un tipo público y el nombre es UpperCamelCase
  Pantalla1State createState() => Pantalla1State();
}

// El guion bajo se elimina para hacerlo público y el nombre es UpperCamelCase
class Pantalla1State extends State<Pantalla1> {
  List<String> items = [];

  void _generateItems() {
    setState(() {
      items = List.generate(10, (index) => "Item #${index + 1}: hola mundo");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Práctica 1 - Rediseño'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      drawer: const AppDrawer(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _generateItems,
        label: const Text('Generar Lista'),
        icon: const Icon(Icons.refresh),
        backgroundColor: Colors.deepPurpleAccent,
        foregroundColor: Colors.white,
      ),
      body: items.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.list_alt, size: 80, color: Colors.grey),
                  SizedBox(height: 10),
                  Text(
                    'Presiona el botón para generar los elementos.',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(10.0),
              itemCount: items.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 4,
                  margin: const EdgeInsets.symmetric(vertical: 8.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.deepPurple[100],
                      child: Text('${index + 1}', style: const TextStyle(color: Colors.deepPurple)),
                    ),
                    title: Text(
                      items[index],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    subtitle: const Text('Elemento de la práctica'),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.deepPurple),
                    onTap: () {},
                  ),
                );
              },
            ),
    );
  }
}