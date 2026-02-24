import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:kemsac_app_movil/pages/bienvenida_page.dart';
import 'package:kemsac_app_movil/pages/formulariocliente_page.dart';
import 'package:kemsac_app_movil/pages/inventario_page.dart';
import 'package:kemsac_app_movil/pages/loginadmin_page.dart';
import 'package:kemsac_app_movil/pages/panelgeneral_page.dart';
import 'package:kemsac_app_movil/pages/procesovehiculo.dart';
import 'package:kemsac_app_movil/pages/productoform_page.dart';
import 'package:kemsac_app_movil/pages/vehiculos_page.dart';
import 'package:kemsac_app_movil/pages/ventas_page.dart';
import 'package:kemsac_app_movil/pages/recuperar_page.dart';

void main() {
  runApp(const MyApp());
}

final GoRouter _router = GoRouter(
  initialLocation: '/bienvenida',
  routes: [
    GoRoute(
      path: '/bienvenida',
      builder: (context, state) => const BienvenidaPage(),
    ),
    GoRoute(
      path: '/loginadmin',
      builder: (context, state) => const LoginAdminPage(),
    ),
    GoRoute(
      path: '/panelgeneral',
      builder: (context, state) => const PanelgeneralPage(),
    ),
    GoRoute(
      path: '/procesovehiculo',
      builder: (context, state) => const ProcesoVehiculoPage(),
    ),
    GoRoute(
      path: '/ventas',
      builder: (context, state) => const VentasPage(),
    ),
    GoRoute(
      path: '/vehiculos',
      builder: (context, state) => const VehiculosPage(),
    ),
    GoRoute(
      path: '/inventario',
      builder: (context, state) => const InventarioPage(),
    ),
    GoRoute(
      path: '/productoform',
      builder: (context, state) => const ProductoFormPage(),
    ),
    GoRoute(
      path: '/formulariocliente',
      builder: (context, state) => const FormularioClientePage(),
    ),
    
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Kemsac App',
      routerConfig: _router,
      theme: ThemeData(primarySwatch: Colors.blue),
    );
  }
}