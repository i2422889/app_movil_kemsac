/*
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class ProcesoVehiculoPage extends StatefulWidget {
  const ProcesoVehiculoPage({super.key});

  @override
  State<ProcesoVehiculoPage> createState() => _ProcesoVehiculoPageState();
}

class _ProcesoVehiculoPageState extends State<ProcesoVehiculoPage> {
  final Dio _dio = Dio(BaseOptions(baseUrl: "http://TU_IP"));

  List vehiculos = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _cargarVehiculos();
  }

  Future<void> _cargarVehiculos() async {
    try {
      final response = await _dio.get("/obtenerVehiculos.php");
      setState(() {
        vehiculos = response.data;
        loading = false;
      });
    } catch (e) {
      _msg("Error al cargar vehículos");
    }
  }

  Future<void> _finalizarVehiculo(Map vehiculo) async {
    try {
      await _dio.post("/cambiarEstado.php", data: {
        "id": vehiculo['id'],
        "estado": "Listo"
      });

      await _dio.post("http://TU_IP:5000/enviar_mensaje", data: {
        "telefono": vehiculo['telefono_cliente'],
        "placa": vehiculo['placa'],
        "marca": vehiculo['marca'],
        "modelo": vehiculo['modelo']
      });

      _msg("Vehículo finalizado y mensaje enviado");
      _cargarVehiculos();
    } catch (e) {
      _msg("Error al finalizar vehículo");
    }
  }

  void _msg(String texto) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(texto)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Proceso de Vehículos"),
        backgroundColor: Colors.red,
      ),
      backgroundColor: const Color(0xFFF5F5F5),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: vehiculos.length,
              itemBuilder: (context, index) {
                final v = vehiculos[index];

                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    title: Text(
                      "${v['placa']} - ${v['marca']}",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text("Estado: ${v['estado']}"),
                    trailing: ElevatedButton(
                      onPressed: v['estado'] == "Listo"
                          ? null
                          : () => _finalizarVehiculo(v),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),
                      child: const Text("FINALIZAR"),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
*/
import 'package:flutter/material.dart';

class ProcesoVehiculoPage extends StatefulWidget {
  const ProcesoVehiculoPage({super.key});

  @override
  State<ProcesoVehiculoPage> createState() => _ProcesoVehiculoPageState();
}

class _ProcesoVehiculoPageState extends State<ProcesoVehiculoPage> {
  List<Map<String, dynamic>> vehiculos = [
    {
      "id": 1,
      "placa": "ABC-123",
      "marca": "Toyota",
      "modelo": "Corolla",
      "estado": "En proceso"
    },
    {
      "id": 2,
      "placa": "XYZ-456",
      "marca": "Hyundai",
      "modelo": "Elantra",
      "estado": "En proceso"
    },
    {
      "id": 3,
      "placa": "LMN-789",
      "marca": "Kia",
      "modelo": "Rio",
      "estado": "Listo"
    },
  ];

  void _finalizarVehiculo(int index) {
    setState(() {
      vehiculos[index]["estado"] = "Listo";
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Vehículo finalizado (modo visual)"),
      ),
    );
  }

  Color _colorEstado(String estado) {
    if (estado == "Listo") {
      return Colors.green;
    } else {
      return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Proceso de Vehículos"),
        backgroundColor: Colors.red,
      ),
      backgroundColor: const Color(0xFFF5F5F5),
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: vehiculos.length,
        itemBuilder: (context, index) {
          final v = vehiculos[index];

          return Card(
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              title: Text(
                "${v['placa']} - ${v['marca']}",
                style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 16),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 5),
                child: Row(
                  children: [
                    const Text("Estado: "),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: _colorEstado(v["estado"]),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        v["estado"],
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
              trailing: ElevatedButton(
                onPressed: v["estado"] == "Listo"
                    ? null
                    : () => _finalizarVehiculo(index),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                ),
                child: const Text("FINALIZAR"),
              ),
            ),
          );
        },
      ),
    );
  }
}