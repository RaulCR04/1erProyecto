import 'package:flutter/material.dart';
import 'menu.dart';

class HubScreen extends StatelessWidget {
  final Function(bool) toggleTheme;
  final bool isDark;

  const HubScreen({super.key, required this.toggleTheme, required this.isDark});

  final List<Map<String, dynamic>> actions = const [
    {"title": "Prácticas", "subtitle": "Módulos de UI/UX", "route": "/practicas", "icon": Icons.design_services, "color": Colors.indigo},
    {"title": "Proyecto", "subtitle": "Kit de Módulos Offline", "route": "/proyecto", "icon": Icons.offline_bolt, "color": Colors.teal},
    {"title": "Ajustes", "subtitle": "Configuración y Temas", "route": "/ajustes", "icon": Icons.tune, "color": Colors.orange},
  ];

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = isDark ? Colors.blueGrey.shade900 : Colors.indigo.shade600;
    final Color textColor = Theme.of(context).colorScheme.onSurface;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Hub Principal 🏠"),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 8,
      ),
      drawer: const AppDrawer(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Bienvenido al Portafolio",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Selecciona una sección para navegar.",
                    style: TextStyle(fontSize: 18, color: textColor.withAlpha(179)), 
                  ),
                ],
              ),
            ),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.9,
              children: actions.map((action) {
                return _buildStyledCard(
                  context,
                  icon: action["icon"] as IconData,
                  title: action["title"] as String,
                  subtitle: action["subtitle"] as String,
                  route: action["route"] as String,
                  color: action["color"] as Color,
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildStyledCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required String route,
    required Color color,
  }) {
    final Color dynamicTextColor = Theme.of(context).colorScheme.onSurface;
    final Color cardBackgroundColor = Theme.of(context).cardColor;

    return InkWell(
      onTap: () => Navigator.pushNamed(context, route),
      borderRadius: BorderRadius.circular(20),
      child: Card(
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: color.withAlpha(128), width: 1.5), 
        ),
        color: cardBackgroundColor,
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 30, color: Colors.white), // CORREGIDO
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: dynamicTextColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 14, color: dynamicTextColor.withAlpha(153)), 
                  ),
                ],
              ),
              Align(
                alignment: Alignment.bottomRight,
                child: Icon(Icons.arrow_forward_ios, size: 18, color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}