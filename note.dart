import 'package:flutter/material.dart';
import 'dart:math';
import 'menu.dart';

class NotasScreen extends StatefulWidget {
  const NotasScreen({super.key});

  @override
  State<NotasScreen> createState() => _NotasScreenState();
}

class _NotasScreenState extends State<NotasScreen> {
  final List<String> notas = [];
  final TextEditingController _controller = TextEditingController();

  Color _getRandomColor() {
    final colors = [
      Colors.yellow.shade200,
      Colors.lightGreen.shade200,
      Colors.lightBlue.shade200,
      Colors.pink.shade100,
      Colors.orange.shade200,
    ];
    return colors[Random().nextInt(colors.length)];
  }

  void _agregarNota() {
    if (_controller.text.trim().isEmpty) return;
    setState(() {
      notas.add(_controller.text.trim());
      _controller.clear();
    });
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Nota agregada correctamente 👍')),
    );
  }

void _borrarTodo() async {
  // 1. Antes del 'await', no hay problema en usar 'context'.
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Confirmar Eliminación'),
      content: const Text('¿Estás seguro de que quieres borrar TODAS las notas?'),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: () => Navigator.of(context).pop(true),
          style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
          child: const Text('Borrar Todo', style: TextStyle(color: Colors.white)),
        ),
      ],
    ),
  );

  // 2. Inmediatamente después del 'await', haz esta comprobación.
  //    Usa 'mounted' directamente, que es una propiedad del State.
  if (!mounted) return; // <-- ESTA ES LA LÍNEA CLAVE Y SU POSICIÓN

  // 3. Ahora que has verificado, el resto del código es seguro.
  if (confirmed == true) {
    setState(() => notas.clear());
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
          content: Text('Todas las notas eliminadas 🗑️'),
          backgroundColor: Colors.red),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Bloc de Notas ✍️'),
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
        elevation: 4,
        actions: [
          IconButton(
            onPressed: notas.isEmpty ? null : _borrarTodo,
            icon: const Icon(Icons.delete_sweep_outlined),
            tooltip: 'Borrar todas las notas',
          )
        ],
      ),
      drawer: const AppDrawer(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _showAddNoteModal(context);
        },
        label: const Text('Nueva Nota'),
        icon: const Icon(Icons.note_add),
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
      ),
      body: notas.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.sticky_note_2_outlined, size: 100, color: Colors.blueGrey),
                  SizedBox(height: 16),
                  Text(
                    'No hay notas.',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
                  ),
                  Text(
                    'Toca el botón "+" para crear una.',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ],
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1.0,
              ),
              itemCount: notas.length,
              itemBuilder: (context, index) {
                return Card(
                  color: _getRandomColor(),
                  elevation: 5,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  child: InkWell(
                    onTap: () => _showNoteDetail(context, notas[index], index),
                    borderRadius: BorderRadius.circular(15),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              notas[index],
                              style: const TextStyle(
                                fontSize: 16,
                                color: Colors.black87,
                              ),
                              maxLines: 6,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Align(
                            alignment: Alignment.bottomRight,
                            child: Text(
                              'Nota #${index + 1}',
                              style: TextStyle(fontSize: 10, color: Colors.black54),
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

  void _showAddNoteModal(BuildContext context) {
    _controller.clear();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            top: 20,
            left: 20,
            right: 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const Text(
                'Escribir Nueva Nota',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _controller,
                autofocus: true,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'Escribe tu nota aquí...',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  filled: true,
                  fillColor: Colors.blueGrey.withAlpha(13),
                ),
              ),
              const SizedBox(height: 15),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    _agregarNota();
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.save),
                  label: const Text('Guardar Nota'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueGrey,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  void _showNoteDetail(BuildContext context, String note, int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: _getRandomColor(),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: Text('Nota #${index + 1}', style: const TextStyle(fontWeight: FontWeight.bold)),
        content: SingleChildScrollView(
          child: Text(note, style: const TextStyle(fontSize: 16)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cerrar', style: TextStyle(color: Colors.black54)),
          ),
        ],
      ),
    );
  }
}