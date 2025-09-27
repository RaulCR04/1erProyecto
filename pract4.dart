import 'dart:math';
import 'package:flutter/material.dart';
import 'menu.dart';

class Pantalla4 extends StatefulWidget {
  const Pantalla4({super.key});

  @override
  State<Pantalla4> createState() => _Pantalla4State();
}

class _Pantalla4State extends State<Pantalla4> {
  final List<String> choices = ['Piedra', 'Papel', 'Tijera'];
  String userChoice = '';
  String deviceChoice = '';
  String result = '';
  int userScore = 0;
  int deviceScore = 0;

  final Map<String, IconData> choiceIcons = {
    'Piedra': Icons.sports_baseball,
    'Papel': Icons.description,
    'Tijera': Icons.content_cut,
  };

  Color _getResultColor() {
    switch (result) {
      case 'Ganaste':
        return Colors.green.shade700;
      case 'Perdiste':
        return Colors.red.shade700;
      case 'Empate':
        return Colors.amber.shade700;
      default:
        return Colors.grey;
    }
  }

  void playRound(String choice) {
    final random = Random();
    final device = choices[random.nextInt(choices.length)];

    setState(() {
      userChoice = choice;
      deviceChoice = device;
      result = determineWinner(choice, device);

      if (result == 'Ganaste') {
        userScore++;
      } else if (result == 'Perdiste') {
        deviceScore++;
      }
    });
  }

  String determineWinner(String user, String device) {
    if (user == device) return 'Empate';

    if ((user == 'Piedra' && device == 'Tijera') ||
        (user == 'Papel' && device == 'Piedra') ||
        (user == 'Tijera' && device == 'Papel')) {
      return 'Ganaste';
    } else {
      return 'Perdiste';
    }
  }

  void resetGame() {
    setState(() {
      userScore = 0;
      deviceScore = 0;
      userChoice = '';
      deviceChoice = '';
      result = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Piedra, Papel o Tijera ⚔️'),
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
        elevation: 6,
      ),
      drawer: const AppDrawer(),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Card(
                elevation: 8,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      const Text(
                        'Puntuación Actual',
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blueGrey),
                      ),
                      const SizedBox(height: 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildScoreDisplay('Tú', userScore, Colors.blue),
                          _buildScoreDisplay('Máquina', deviceScore, Colors.red),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 40),
              const Text(
                'Elige tu jugada:',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: choices.map((choice) {
                  return _buildChoiceButton(choice);
                }).toList(),
              ),
              const SizedBox(height: 40),
              if (userChoice.isNotEmpty) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildSelectionDisplay('Tú', userChoice, Colors.blue),
                    _buildSelectionDisplay('Máquina', deviceChoice, Colors.red),
                  ],
                ),
                const SizedBox(height: 30),
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 300),
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    color: _getResultColor(),
                  ),
                  child: Text(
                    result.isNotEmpty ? result : '¡A Jugar!',
                  ),
                ),
              ] else
                const Text(
                  'Presiona un ícono para empezar.',
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),
              const SizedBox(height: 40),
              ElevatedButton.icon(
                onPressed: resetGame,
                icon: const Icon(Icons.history, size: 20),
                label: const Text('Reiniciar Partida'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueGrey,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildScoreDisplay(String label, int score, Color color) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 18, color: color, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          '$score',
          style: TextStyle(fontSize: 40, fontWeight: FontWeight.w900, color: color),
        ),
      ],
    );
  }

  Widget _buildChoiceButton(String choice) {
    final isSelected = userChoice == choice;
    return InkWell(
      onTap: () => playRound(choice),
      borderRadius: BorderRadius.circular(20),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
         color: isSelected ? Colors.blueGrey.withAlpha(51) : Colors.white, 
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Colors.blueGrey.shade700 : Colors.blueGrey.shade200,
            width: isSelected ? 3 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.blueGrey.withAlpha(102), 
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  )
                ]
              : [],
        ),
        child: Column(
          children: [
            Icon(
              choiceIcons[choice],
              size: 50,
              color: Colors.blueGrey,
            ),
            const SizedBox(height: 5),
            Text(
              choice,
              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blueGrey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectionDisplay(String label, String selection, Color color) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withAlpha(26),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            choiceIcons[selection],
            size: 60,
            color: color,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          selection,
          style: TextStyle(color: color, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}