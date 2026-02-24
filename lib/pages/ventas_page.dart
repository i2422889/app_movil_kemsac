import 'package:flutter/material.dart';
import 'package:kemsac_app_movil/pages/registroproductomanual_page.dart';
import 'formulariocliente_page.dart';

class VentasPage extends StatefulWidget {
  const VentasPage({super.key});

  @override
  State<VentasPage> createState() => _VentasPageState();
}

class _VentasPageState extends State<VentasPage> {
  bool isScannerActive = false;
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _barcodeController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    _barcodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF050A18),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 18),
          onPressed: () => Navigator.maybePop(context),
        ),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("REGISTRAR VENTA", 
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white)),
            Text("PUNTO DE VENTA - KEMSAC", 
                style: TextStyle(fontSize: 10, color: Colors.grey)),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildScannerSection(),
            const SizedBox(height: 30),
            const Text("BÚSQUEDA MANUAL DE PRODUCTOS",
                style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            _buildSearchField(),
            const SizedBox(height: 15),
            
            // --- NUEVO BOTÓN REGISTRAR MANUALMENTE ---
            _buildManualRegisterButton(),
            // -----------------------------------------
          ],
        ),
      ),
      bottomNavigationBar: _buildTotalBar(context),
    );
  }

  // Widget del nuevo botón
  Widget _buildManualRegisterButton() {
  return OutlinedButton(
    onPressed: () {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true, // Esto es vital para que no se corte con el teclado
        backgroundColor: Colors.transparent,
        builder: (context) => const RegistroProductoPage(),
      );
    },
    style: OutlinedButton.styleFrom(
      side: const BorderSide(color: Colors.cyan, width: 1),
      minimumSize: const Size(double.infinity, 50),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    child: const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.add_box_outlined, color: Colors.cyan, size: 20),
        SizedBox(width: 10),
        Text("REGISTRAR PRODUCTO NUEVO", 
            style: TextStyle(color: Colors.cyan, fontWeight: FontWeight.bold)),
      ],
    ),
  );
}

  Widget _buildScannerSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0F1525),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("ESCÁNER DE CÓDIGO DE BARRAS", 
                  style: TextStyle(color: Colors.grey[400], fontSize: 12)),
              _statusBadge(),
            ],
          ),
          const SizedBox(height: 20),
          if (isScannerActive) ...[
            Container(
              height: 120,
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.cyan.withOpacity(0.5), width: 1),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.qr_code_scanner, color: Colors.cyan, size: 50),
                  SizedBox(height: 10),
                  Text("Escanea el código de barras del producto",
                      style: TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                Expanded(child: _buildInput("Código de barras...", _barcodeController)),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.cyan,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: const Text("BUSCAR", 
                      style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                )
              ],
            )
          ] else
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => setState(() => isScannerActive = true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white10,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text("ACTIVAR CÁMARA", style: TextStyle(color: Colors.white)),
              ),
            ),
        ],
      ),
    );
  }

  Widget _statusBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: isScannerActive ? Colors.cyan : Colors.grey[800],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(isScannerActive ? "ACTIVO" : "INACTIVO",
          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black)),
    );
  }

  Widget _buildSearchField() {
    return TextField(
      controller: _searchController,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        prefixIcon: const Icon(Icons.search, color: Colors.grey),
        hintText: "Buscar por nombre o categoría...",
        hintStyle: const TextStyle(color: Colors.grey),
        filled: true,
        fillColor: const Color(0xFF0F1525),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15), 
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildTotalBar(BuildContext context) {
    return Container(
      height: 160,
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30), 
          topRight: Radius.circular(30),
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("TOTAL A PAGAR", 
                        style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
                    Text("S/ 45.00", 
                        style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                  ],
                ),
                CircleAvatar(
                  backgroundColor: Colors.white24, 
                  child: Icon(Icons.shopping_cart, color: Colors.white),
                ),
              ],
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (context) => const FormularioClientePage(),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.check_circle_outline, color: Colors.red),
                  SizedBox(width: 10),
                  Text("FINALIZAR VENTA", 
                      style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 16)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildInput(String hint, TextEditingController controller) {
    return TextField(
      controller: controller,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
        filled: true,
        fillColor: const Color(0xFF050A18),
        contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
      ),
    );
  }
}