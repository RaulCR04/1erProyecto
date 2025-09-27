import 'package:flutter/material.dart';
import 'menu.dart';


class Pantalla2 extends StatefulWidget {
  const Pantalla2({super.key});

  @override
  
  Pantalla2State createState() => Pantalla2State();
}


class Pantalla2State extends State<Pantalla2> {
  List<String> items = [];

  void _addItem() {
    setState(() {
      items.add("Item #${items.length + 1}: hola mundo");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Práctica 2 - Lista Dinámica'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        elevation: 4,
      ),
      drawer: const AppDrawer(),
      body: items.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.inbox, size: 100, color: Colors.teal),
                  SizedBox(height: 16),
                  Text(
                    '¡Tu lista está vacía! 🗑️',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Toca el botón flotante para añadir un nuevo ítem.',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 12.0),
              itemCount: items.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Card(
                    color: Colors.white,
                    elevation: 6,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                      side: BorderSide(color: Colors.teal.shade100, width: 1),
                    ),
                    child: ListTile(
                      leading: const Icon(
                        Icons.check_circle_outline,
                        color: Colors.teal,
                        size: 28,
                      ),
                      title: Text(
                        items[index],
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          color: Colors.black87,
                        ),
                      ),
                      trailing: Text(
                        '#${index + 1}',
                        style: TextStyle(
                            color: Colors.teal.shade400,
                            fontWeight: FontWeight.bold),
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addItem,
        icon: const Icon(Icons.add_circle),
        label: const Text('Añadir Elemento'),
        tooltip: 'Agrega un nuevo ítem a la lista',
        backgroundColor: Colors.teal.shade600,
        foregroundColor: Colors.white,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}