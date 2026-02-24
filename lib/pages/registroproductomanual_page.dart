import 'package:flutter/material.dart';

class RegistroProductoPage extends StatefulWidget {
  const RegistroProductoPage({super.key});

  @override
  State<RegistroProductoPage> createState() => _RegistroProductoModalState();
}

class _RegistroProductoModalState extends State<RegistroProductoPage> {
  final _formKey = GlobalKey<FormState>();
  
  // Controladores para capturar los datos
  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _precioController = TextEditingController();
  final TextEditingController _codigoController = TextEditingController();
  final TextEditingController _cantidadController = TextEditingController(text: "1");

  @override
  void dispose() {
    _nombreController.dispose();
    _precioController.dispose();
    _codigoController.dispose();
    _cantidadController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Ajustar el modal cuando sale el teclado
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      padding: EdgeInsets.fromLTRB(20, 20, 20, bottomInset + 20),
      decoration: const BoxDecoration(
        color: Color(0xFF0F1525),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Línea superior decorativa
              Center(
                child: Container(
                  width: 50,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "REGISTRO MANUAL",
                style: TextStyle(color: Colors.cyan, fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const Text(
                "Ingrese los detalles del producto",
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
              const SizedBox(height: 25),

              // Campo Código (opcional si el scanner falló)
              _buildLabel("CÓDIGO DE BARRAS / SKU"),
              _buildInputField(_codigoController, "Ej: 77501234...", Icons.qr_code),
              
              const SizedBox(height: 15),

              // Campo Nombre
              _buildLabel("NOMBRE DEL PRODUCTO"),
              _buildInputField(_nombreController, "Ej: Detergente Sapolio 5kg", Icons.shopping_bag),

              const SizedBox(height: 15),

              Row(
                children: [
                  // Campo Precio
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel("PRECIO (S/)"),
                        _buildInputField(_precioController, "0.00", Icons.payments, isNumber: true),
                      ],
                    ),
                  ),
                  const SizedBox(width: 15),
                  // Campo Cantidad
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel("CANTIDAD"),
                        _buildInputField(_cantidadController, "1", Icons.add_shopping_cart, isNumber: true),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // Botones de acción
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("CANCELAR", style: TextStyle(color: Colors.grey)),
                    ),
                  ),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          // Aquí iría la lógica para agregar al carrito
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Producto agregado correctamente")),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.cyan,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text("AGREGAR", 
                          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, left: 4),
      child: Text(text, style: const TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildInputField(TextEditingController controller, String hint, IconData icon, {bool isNumber = false}) {
    return TextFormField(
      controller: controller,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      style: const TextStyle(color: Colors.white),
      validator: (value) => value!.isEmpty ? "Requerido" : null,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.cyan, size: 20),
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white24, fontSize: 14),
        filled: true,
        fillColor: const Color(0xFF050A18),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Colors.white10)),
      ),
    );
  }
}