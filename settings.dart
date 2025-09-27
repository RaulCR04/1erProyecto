import 'package:flutter/material.dart';
import '../menu.dart';

class AjustesScreen extends StatelessWidget {
  final Function(bool) toggleTheme;
  final bool isDark;

  const AjustesScreen({super.key, required this.toggleTheme, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = isDark ? Colors.blueGrey.shade700 : Colors.blue.shade700;
    final Color accentColor = isDark ? Colors.white : Colors.black87;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Configuración de la Aplicación ⚙️"),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 8,
      ),
      drawer: const AppDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'APARIENCIA',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
            ),
            const SizedBox(height: 10),
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: SwitchListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                title: Text(
                  "Modo Oscuro",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: accentColor),
                ),
                subtitle: Text(
                  isDark ? "Activado (Tema Oscuro)" : "Desactivado (Tema Claro)",
                  style: TextStyle(color: accentColor.withAlpha(153)), 
                ),
                secondary: Icon(
                  isDark ? Icons.nights_stay : Icons.wb_sunny,
                  color: primaryColor,
                ),
                value: isDark,
                onChanged: toggleTheme,
                activeThumbColor: primaryColor,
              ),
            ),
            const SizedBox(height: 30),
            const Divider(thickness: 1),
            const SizedBox(height: 30),
            Text(
              'INFORMACIÓN',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
            ),
            const SizedBox(height: 10),
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.info_outline, color: primaryColor),
                    title: const Text(
                      "Acerca de la Aplicación",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      showAboutDialog(
                          context: context,
                          applicationName: "Portafolio Flutter",
                          applicationVersion: "1.0.0",
                          applicationLegalese: "Autor: Valeria Iridian",
                          children: [
                            const SizedBox(height: 15),
                            Text('Este proyecto es un portafolio de prácticas de UI/UX en Flutter.'),
                          ]);
                    },
                  ),
                  const Divider(indent: 72, height: 1),
                  ListTile(
                    leading: Icon(Icons.code, color: primaryColor),
                    title: const Text(
                      "Ver Autor",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    subtitle: const Text("Valeria Iridian"),
                    trailing: const Icon(Icons.person_pin),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Autor: Valeria Iridian'),
                          backgroundColor: Colors.indigo,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}