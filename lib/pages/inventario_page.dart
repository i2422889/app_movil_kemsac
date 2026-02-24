import 'package:flutter/material.dart';
import 'package:kemsac_app_movil/pages/productoform_page.dart';

class InventarioPage extends StatelessWidget {
  const InventarioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Inventario"),
        backgroundColor: Colors.red,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.red,
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const ProductoFormPage(),
            ),
          );
        },
      ),
      body: ListView.builder(
        itemCount: 5, // luego vendrá de la API
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: const Icon(Icons.inventory),
              title: Text("Producto $index"),
              subtitle: const Text("Stock: 10 | Precio: S/ 50"),
              trailing: PopupMenuButton<String>(
                onSelected: (value) {
                  if (value == 'edit') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ProductoFormPage(),
                      ),
                    );
                  }
                },
                itemBuilder: (context) => const [
                  PopupMenuItem(value: 'edit', child: Text("Editar")),
                  PopupMenuItem(value: 'delete', child: Text("Eliminar")),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}