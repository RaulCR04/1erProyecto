import 'package:flutter/material.dart';
import 'hub.dart';
import 'indexpract.dart';
import 'settings.dart';
import 'pract1.dart';
import 'pract2.dart';
import 'pract3.dart';
import 'pract4.dart';
import 'imc.dart';
import 'gallery.dart';
import 'parimpar.dart';
import 'note.dart';
import 'indexproyect.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode themeMode = ThemeMode.light;

  void toggleTheme(bool isDark) {
    setState(() {
      themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Portafolio',
      debugShowCheckedModeBanner: false,
      themeMode: themeMode,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      initialRoute: '/',
      routes: {
        '/': (_) => HubScreen(toggleTheme: toggleTheme, isDark: themeMode == ThemeMode.dark),
        '/practicas': (_) => const PracticasIndex(),
        '/ajustes': (_) => AjustesScreen(toggleTheme: toggleTheme, isDark: themeMode == ThemeMode.dark),
        '/p1': (_) => const Pantalla1(),
        '/p2': (_) => const Pantalla2(),
        '/p3': (_) => const Pantalla3(),
        '/p4': (_) => const Pantalla4(),
        '/proyecto': (_) => const ProyectoIndex(),
        '/notas': (_) => const NotasScreen(),
        '/imc': (_) => const ImcScreen(),
        '/galeria': (_) => GaleriaScreen(),
        '/parimpar': (_) => const ParImparScreen(),
      },
    );
  }
}