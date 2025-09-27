import 'dart:math';
import 'package:flutter/material.dart';
import 'menu.dart';

class ParImparScreen extends StatefulWidget {
  const ParImparScreen({super.key});

  @override
  State<ParImparScreen> createState() => _ParImparScreenState();
}

class _ParImparScreenState extends State<ParImparScreen> {
  String userChoice = 'Par';
  int userScore = 0;
  int cpuScore = 0;
  int? lastUserNumber;
  int? lastCpuNumber;

  Color _getChoiceColor(String choice) {
    return choice == 'Par' ? Colors.lightGreen.shade700 : Colors.red.shade700;
  }

  Color _getResultColor(String result) {
    switch (result) {
      case 'Ganaste':
        return Colors.green;
      case 'Perdiste':
        return Colors.red;
      default:
        return Colors.amber;
    }
  }

  void jugar(int numero) {
    final cpu = Random().nextInt(6);
    final suma = numero + cpu;
    String resultado;

    if ((suma % 2 == 0 && userChoice == 'Par') || (suma % 2 == 1 && userChoice == 'Impar')) {
      resultado = 'Ganaste';
      userScore++;
    } else {
      resultado = 'Perdiste';
      cpuScore++;
    }

    setState(() {
      lastUserNumber = numero;
      lastCpuNumber = cpu;
    });

    _showResultModal(numero, cpu, suma, resultado);
  }

  void _showResultModal(int userNum, int cpuNum, int sum, String result) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey.shade900,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: Center(
          child: Text(
            result.toUpperCase(),
            style: TextStyle(
              color: _getResultColor(result),
              fontSize: 30,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Apostaste a: $userChoice',
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
            const Divider(color: Colors.white30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildPlayerRoll('Tú', userNum),
                _buildPlayerRoll('CPU', cpuNum),
              ],
            ),
            const SizedBox(height: 15),
            Text(
              'Suma Total: $sum (${sum % 2 == 0 ? 'Par' : 'Impar'})',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          Center(
            child: TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Continuar', style: TextStyle(color: Colors.amber)),
            ),
          ),
        ],
      ),
    );
  }

  void reiniciar() {
    setState(() {
      userScore = 0;
      cpuScore = 0;
      lastUserNumber = null;
      lastCpuNumber = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Par o Impar 🎲'),
        backgroundColor: Colors.blueGrey.shade800,
        foregroundColor: Colors.white,
        elevation: 8,
      ),
      drawer: const AppDrawer(),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildScoreboard(),
              const SizedBox(height: 40),
              const Text(
                'Elige tu apuesta:',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildChoiceButton('Par', Icons.looks_two),
                  _buildChoiceButton('Impar', Icons.looks_one),
                ],
              ),
              const SizedBox(height: 40),
              const Text(
                'Selecciona tu número (0 a 5):',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: List.generate(6, (i) {
                  return _buildNumberChip(i);
                }),
              ),
              const SizedBox(height: 40),
              if (lastUserNumber != null) _buildLastPlaySummary(),
              const SizedBox(height: 20),
              TextButton.icon(
                onPressed: reiniciar,
                icon: const Icon(Icons.restart_alt, color: Colors.blueGrey),
                label: const Text('Reiniciar Marcador'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildScoreboard() {
    return Card(
      elevation: 10,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      color: Colors.blueGrey.shade900,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 30),
        child: Column(
          children: [
            const Text(
              'MARCADOR',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w900,
                color: Colors.amber,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildScoreTile('Tú', userScore, Colors.lightGreen),
                _buildScoreTile('CPU', cpuScore, Colors.redAccent),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScoreTile(String label, int score, Color color) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 18, color: color, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          '$score',
          style: TextStyle(fontSize: 40, fontWeight: FontWeight.w900, color: Colors.white),
        ),
      ],
    );
  }

  Widget _buildChoiceButton(String choice, IconData icon) {
    final isSelected = userChoice == choice;
    return InkWell(
      onTap: () {
        setState(() => userChoice = choice);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        decoration: BoxDecoration(
          color: isSelected ? _getChoiceColor(choice) : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: isSelected ? _getChoiceColor(choice).withAlpha(128) : Colors.black12, 
              blurRadius: 5,
              offset: const Offset(0, 3),
            )
          ],
        ),
        child: Column(
          children: [
            Icon(icon, size: 40, color: isSelected ? Colors.white : Colors.black87),
            const SizedBox(height: 5),
            Text(
              choice,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black87,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNumberChip(int number) {
    return ActionChip(
      onPressed: () => jugar(number),
      label: Text('$number', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
      backgroundColor: Colors.amber.shade200,
      avatar: CircleAvatar(
        backgroundColor: Colors.amber.shade700,
        child: Text('$number', style: const TextStyle(color: Colors.white, fontSize: 12)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      elevation: 3,
    );
  }

  Widget _buildPlayerRoll(String player, int number) {
    return Column(
      children: [
        Text(player, style: const TextStyle(color: Colors.white54, fontSize: 16)),
        const SizedBox(height: 5),
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.amber, width: 3),
          ),
          child: Center(
            child: Text(
              '$number',
              style: const TextStyle(fontSize: 35, fontWeight: FontWeight.w900, color: Colors.black),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLastPlaySummary() {
    return Card(
      color: Colors.blueGrey.shade100,
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text(
              'Tu última jugada: $lastUserNumber',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.blue),
            ),
            Text(
              'CPU: $lastCpuNumber',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.red),
            ),
          ],
        ),
      ),
    );
  }
}