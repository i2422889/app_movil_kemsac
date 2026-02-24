import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class RegisterProductWidget extends StatelessWidget {
  final VoidCallback agregarProductoManual;
  final VoidCallback scanProducto;

  const RegisterProductWidget({
    Key? key,
    required this.agregarProductoManual,
    required this.scanProducto,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: agregarProductoManual,
            child: const Text("Agregar Producto"),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: ElevatedButton(
            onPressed: scanProducto,
            child: const Text("Escanear Producto"),
          ),
        ),
      ],
    );
  }
}
