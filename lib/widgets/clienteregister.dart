import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ClientRegisterWidget extends StatelessWidget {
  final TextEditingController dniCtrl;
  final VoidCallback scanDNI;
  final VoidCallback registrarCliente;

  const ClientRegisterWidget({
    Key? key,
    required this.dniCtrl,
    required this.scanDNI,
    required this.registrarCliente,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: dniCtrl,
            decoration: const InputDecoration(
              labelText: "DNI del Cliente",
              border: OutlineInputBorder(),
            ),
          ),
        ),
        const SizedBox(width: 5),
        IconButton(icon: const Icon(Icons.qr_code_scanner), onPressed: scanDNI),
        ElevatedButton(
          onPressed: registrarCliente,
          child: const Text("Registrar Cliente"),
        ),
      ],
    );
  }
}
