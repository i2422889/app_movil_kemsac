import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PanelgeneralPage extends StatelessWidget {
  const PanelgeneralPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> menuItems = [
      {'title': 'Ventas', 'icon': Icons.shopping_bag, 'route': '/ventas'},
      {
        'title': 'Vehículos',
        'icon': Icons.directions_car,
        'route': '/vehiculos',
      },
      {'title': 'Órdenes', 'icon': Icons.assignment, 'route': '/ordenes'},
      {'title': 'Inventario', 'icon': Icons.inventory, 'route': '/inventario'},
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          'PANEL DE CONTROL - KEMSAC',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [

          // 🔥 NAVBAR
          Container(
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.symmetric(horizontal: 10),
            height: 60,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _navButton(context, "Ventas", "/ventas", Colors.blue),
                  _navButton(context, "Vehículos", "/vehiculos", Colors.red),
                  _navButton(context, "Proceso", "/procesovehiculo", Colors.orange),
                  _navButton(context, "Órdenes", "/ordenes", Colors.blue),
                  _navButton(context, "Inventario", "/inventario", Colors.red),
                ],
              ),
            ),
          ),

          // 🔵 GRID
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: menuItems.map((item) {
                  return _menuCard(
                    context,
                    title: item['title'],
                    icon: item['icon'],
                    route: item['route'],
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🔥 BOTÓN NAV
  Widget _navButton(
      BuildContext context, String title, String route, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        onPressed: () {
          context.go(route); // ✅ GoRouter
        },
        child: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  // 🔹 GRID CARD
  Widget _menuCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    String? route,
  }) {
    return InkWell(
      onTap: route != null
          ? () => context.go(route!) // ✅ GoRouter
          : null,
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: Colors.black),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}