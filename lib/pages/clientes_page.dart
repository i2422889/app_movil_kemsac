import 'package:flutter/material.dart';

class ClientesPage extends StatelessWidget {
  const ClientesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Listado de Clientes'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // luego agregamos formulario
        },
        child: const Icon(Icons.add),
      ),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.person),
            title: Text('Juan Pérez'),
            subtitle: Text('Cel: 987654321'),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.person),
            title: Text('María López'),
            subtitle: Text('Cel: 912345678'),
          ),
        ],
      ),
    );
  }
}
