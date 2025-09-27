import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    const Color headerColor = Color(0xFF2C3E50); // Azul oscuro/gris
    const Color accentColor = Color(0xFF3498DB); // Azul brillante

    return Drawer(
      child: Column(
        children: <Widget>[
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(
              color: headerColor,
              gradient: LinearGradient(
                colors: [Color(0xFF34495E), headerColor],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            accountName: const Text(
              'Portafolio Flutter',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            accountEmail: const Text(
              'Prácticas y Proyectos UI/UX',
              style: TextStyle(color: Colors.white70),
            ),
            currentAccountPicture: CircleAvatar(
              backgroundColor: accentColor,
              child: const Icon(Icons.code_rounded, size: 40, color: Colors.white),
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: <Widget>[
                _buildDrawerItem(
                  context,
                  title: 'Inicio',
                  icon: Icons.dashboard_outlined,
                  route: '/',
                  isReplacement: true,
                  accentColor: accentColor,
                ),
                _buildDrawerItem(
                  context,
                  title: 'Prácticas',
                  icon: Icons.format_list_numbered,
                  route: '/practicas',
                  accentColor: accentColor,
                ),
                _buildDrawerItem(
                  context,
                  title: 'Proyecto Offline',
                  icon: Icons.offline_bolt_outlined,
                  route: '/proyecto',
                  accentColor: accentColor,
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  child: Divider(),
                ),
                _buildDrawerItem(
                  context,
                  title: 'Ajustes',
                  icon: Icons.settings_applications,
                  route: '/ajustes',
                  accentColor: accentColor,
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 20.0, top: 10.0),
              child: Text(
                'Desarrollado con Flutter 💙',
                style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(
    BuildContext context, {
    required String title,
    required IconData icon,
    required String route,
    bool isReplacement = false,
    required Color accentColor,
  }) {
    return ListTile(
      leading: Icon(icon, color: accentColor),
      title: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
      onTap: () {
        Navigator.pop(context);
        if (isReplacement) {
          Navigator.pushReplacementNamed(context, route);
        } else {
          Navigator.pushNamed(context, route);
        }
      },
    );
  }
}