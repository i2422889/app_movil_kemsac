import 'package:flutter/material.dart';

class VehiculosPage extends StatefulWidget {
  const VehiculosPage({super.key});

  @override
  State<VehiculosPage> createState() => _VehiculosPageState();
}

class _VehiculosPageState extends State<VehiculosPage> {
  final _placaCtrl = TextEditingController();
  final _marcaCtrl = TextEditingController();
  final _modeloCtrl = TextEditingController();
  final _anioCtrl = TextEditingController();
  final _colorCtrl = TextEditingController();

  void _guardarVehiculo() {
    if (_placaCtrl.text.isEmpty ||
        _marcaCtrl.text.isEmpty ||
        _modeloCtrl.text.isEmpty ||
        _anioCtrl.text.isEmpty) {
      _msg("Complete todos los campos obligatorios");
      return;
    }

    _msg("Vehículo registrado correctamente");

    _placaCtrl.clear();
    _marcaCtrl.clear();
    _modeloCtrl.clear();
    _anioCtrl.clear();
    _colorCtrl.clear();

    // 🔙 REGRESAR AL PANEL (opcional)
    Future.delayed(const Duration(seconds: 1), () {
      Navigator.pop(context);
    });
  }

  void _msg(String texto) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(texto)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Registro de Vehículos"),
        backgroundColor: Colors.red,

        // 🔙 BOTÓN VOLVER
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      backgroundColor: const Color(0xFFF5F5F5),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _input(_placaCtrl, "Placa", Icons.confirmation_number),
            const SizedBox(height: 15),
            _input(_marcaCtrl, "Marca", Icons.directions_car),
            const SizedBox(height: 15),
            _input(_modeloCtrl, "Modelo", Icons.car_rental),
            const SizedBox(height: 15),
            _input(
              _anioCtrl,
              "Año",
              Icons.calendar_today,
              keyboard: TextInputType.number,
            ),
            const SizedBox(height: 15),
            _input(_colorCtrl, "Color", Icons.color_lens),
            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: _guardarVehiculo,
                icon: const Icon(Icons.save),
                label: const Text(
                  "GUARDAR VEHÍCULO",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _input(
    TextEditingController controller,
    String label,
    IconData icon, {
    TextInputType keyboard = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboard,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}