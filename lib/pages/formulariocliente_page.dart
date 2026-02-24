import 'package:flutter/material.dart';

class FormularioClientePage extends StatefulWidget {
  // Se agregó el constructor const para evitar errores en las rutas
  const FormularioClientePage({super.key});

  @override
  FormularioClientePageState createState() => FormularioClientePageState();
}

class FormularioClientePageState extends State<FormularioClientePage> {
  String selectedMetodo = "EFECTIVO";
  bool generarBoleta = false;
  bool enviarWhatsapp = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
          top: 20, 
          left: 20, 
          right: 20, 
          bottom: MediaQuery.of(context).viewInsets.bottom + 20
      ),
      decoration: const BoxDecoration(
        color: Color(0xFF0F1525),
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 50, 
                height: 5, 
                decoration: BoxDecoration(
                  color: Colors.grey[700], 
                  borderRadius: BorderRadius.circular(10)
                )
              )
            ),
            const SizedBox(height: 20),
            _title("DATOS DEL CLIENTE"),
            _buildField("DNI / RUC", Icons.badge),
            _buildField("Nombres Completos", Icons.person),
            _buildField("Teléfono", Icons.phone, isNumber: true),
            
            const SizedBox(height: 20),
            _title("MÉTODO DE PAGO"),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _metodoPagoItem("EFECTIVO", Icons.money),
                _metodoPagoItem("YAPE", Icons.qr_code_2),
                _metodoPagoItem("PLIN", Icons.phonelink_ring),
                _metodoPagoItem("TARJETA", Icons.credit_card),
              ],
            ),
            
            const SizedBox(height: 20),
            SwitchListTile(
              title: const Text("Generar Boleta Electrónica", 
                  style: TextStyle(color: Colors.white, fontSize: 14)),
              value: generarBoleta,
              activeColor: Colors.cyan,
              onChanged: (val) => setState(() => generarBoleta = val),
            ),
            if (generarBoleta)
              SwitchListTile(
                title: const Text("Enviar por WhatsApp", 
                    style: TextStyle(color: Colors.white70, fontSize: 14)),
                secondary: const Icon(Icons.send, color: Colors.green),
                value: enviarWhatsapp,
                activeColor: Colors.green,
                onChanged: (val) => setState(() => enviarWhatsapp = val),
              ),
            
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Lógica para procesar la venta
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Venta Registrada Exitosamente"))
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.cyan,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
              child: const Text("CONFIRMAR Y ENVIAR", 
                  style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _title(String t) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8.0),
    child: Text(t, style: const TextStyle(color: Colors.grey, fontSize: 11, fontWeight: FontWeight.bold)),
  );

  Widget _buildField(String label, IconData icon, {bool isNumber = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.cyan, size: 18),
          labelText: label,
          labelStyle: const TextStyle(color: Colors.grey),
          filled: true,
          fillColor: const Color(0xFF050A18),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }

  Widget _metodoPagoItem(String nombre, IconData icon) {
    bool isSelected = selectedMetodo == nombre;
    return GestureDetector(
      onTap: () => setState(() => selectedMetodo = nombre),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.cyan : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.white10),
        ),
        child: Column(
          children: [
            Icon(icon, color: isSelected ? Colors.black : Colors.white),
            Text(nombre, 
                style: TextStyle(
                    color: isSelected ? Colors.black : Colors.white, 
                    fontSize: 9
                )
            ),
          ],
        ),
      ),
    );
  }
}