import 'package:flutter/material.dart';
import 'menu.dart';

class ImcScreen extends StatefulWidget {
  const ImcScreen({super.key});

  @override
  State<ImcScreen> createState() => _ImcScreenState();
}

class _ImcScreenState extends State<ImcScreen> {
  final _formKey = GlobalKey<FormState>();
  final _alturaController = TextEditingController();
  final _pesoController = TextEditingController();

  double? _imcResult;
  String _imcCategory = '';

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Bajo peso':
        return Colors.orange.shade600;
      case 'Normal':
        return Colors.green.shade600;
      case 'Sobrepeso':
        return Colors.amber.shade700;
      case 'Obesidad':
        return Colors.red.shade700;
      default:
        return Colors.grey.shade500;
    }
  }

  void _calcularIMC() {
    if (_formKey.currentState!.validate()) {
      final altura = double.parse(_alturaController.text);
      final peso = double.parse(_pesoController.text);
      final imc = peso / (altura * altura);

      String categoria;
      if (imc < 18.5) {
        categoria = "Bajo peso";
      } else if (imc < 25) {
        categoria = "Normal";
      } else if (imc < 30) {
        categoria = "Sobrepeso";
      } else {
        categoria = "Obesidad";
      }

      setState(() {
        _imcResult = imc;
        _imcCategory = categoria;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('IMC calculado: ${imc.toStringAsFixed(2)}'),
          backgroundColor: _getCategoryColor(categoria),
        ),
      );
    }
  }

  void _limpiar() {
    _formKey.currentState!.reset();
    _alturaController.clear();
    _pesoController.clear();
    setState(() {
      _imcResult = null;
      _imcCategory = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora de IMC 🍎'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        elevation: 6,
      ),
      drawer: const AppDrawer(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _calcularIMC,
        icon: const Icon(Icons.fitness_center),
        label: const Text('Calcular IMC'),
        backgroundColor: Colors.teal.shade600,
        foregroundColor: Colors.white,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Índice de Masa Corporal',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.teal),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'Ingresa tu peso y altura en el sistema métrico.',
                style: TextStyle(fontSize: 16, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              _buildTextFormField(
                controller: _alturaController,
                labelText: 'Altura (metros)',
                icon: Icons.height,
                validator: (v) {
                  final n = double.tryParse(v ?? '');
                  if (n == null || n <= 0) return 'Ingrese una altura válida (e.g., 1.75)';
                  return null;
                },
              ),
              const SizedBox(height: 20),
              _buildTextFormField(
                controller: _pesoController,
                labelText: 'Peso (kilogramos)',
                icon: Icons.scale,
                validator: (v) {
                  final n = double.tryParse(v ?? '');
                  if (n == null || n <= 0) return 'Ingrese un peso válido (e.g., 70.5)';
                  return null;
                },
              ),
              const SizedBox(height: 30),
              OutlinedButton.icon(
                onPressed: _limpiar,
                icon: const Icon(Icons.refresh, color: Colors.teal),
                label: const Text('Limpiar Campos'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  side: const BorderSide(color: Colors.teal),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
              const SizedBox(height: 40),
              if (_imcResult != null)
                _buildResultCard(
                  imc: _imcResult!,
                  category: _imcCategory,
                  color: _getCategoryColor(_imcCategory),
                )
              else
                _buildPlaceholderCard(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextFormField({
    required TextEditingController controller,
    required String labelText,
    required IconData icon,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      textInputAction: TextInputAction.next,
      decoration: InputDecoration(
        labelText: labelText,
        prefixIcon: Icon(icon, color: Colors.teal),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
       fillColor: Colors.teal.withAlpha(13), 
      ),
      validator: validator,
    );
  }

  Widget _buildResultCard({
    required double imc,
    required String category,
    required Color color,
  }) {
    return Card(
      elevation: 10,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: color, width: 3),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text(
              'Tu Resultado IMC',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
            const SizedBox(height: 15),
            Text(
              imc.toStringAsFixed(2),
              style: TextStyle(fontSize: 60, fontWeight: FontWeight.w900, color: color),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
              decoration: BoxDecoration(
               color: color.withAlpha(51),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                category.toUpperCase(),
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholderCard() {
    return Card(
      elevation: 5,
      color: Colors.grey.shade100,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          children: [
            Icon(Icons.monitor_weight_outlined, size: 50, color: Colors.grey.shade400),
            const SizedBox(height: 10),
            const Text(
              'Aún no hay resultado',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
            const SizedBox(height: 5),
            const Text(
              'Introduce tus datos y presiona "Calcular IMC".',
              style: TextStyle(fontSize: 14, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}