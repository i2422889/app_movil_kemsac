import 'package:flutter/material.dart';
import 'package:kemsac_app_movil/pages/formulariocliente_page.dart';
import 'package:kemsac_app_movil/pages/inventario_page.dart';
import 'package:kemsac_app_movil/pages/panelgeneral_page.dart';
import 'package:kemsac_app_movil/pages/loginadmin_page.dart';
import 'package:kemsac_app_movil/pages/procesovehiculo.dart';
import 'package:kemsac_app_movil/pages/productoform_page.dart';
import 'package:kemsac_app_movil/pages/ventas_page.dart';
import 'package:kemsac_app_movil/pages/recuperar_page.dart';
import 'package:kemsac_app_movil/pages/vehiculos_page.dart';


final Map<String, WidgetBuilder> appRoutes = {
  '/ventas': (context) => const VentasPage(), // Ruta para productos (cliente)
  '/panelgeneral': (context) => const PanelgeneralPage(),
  '/productoform': (context) => const ProductoFormPage(),
  '/formulariocliente': (context) => const FormularioClientePage(),
  '/inventario': (context) => const InventarioPage(),
  '/procesovehiculo': (context) => const ProcesoVehiculoPage(),
  '/loginadmin': (context) =>
      const LoginAdminPage(), // Ruta para el panel de control (administrador)
  // '/recuperar': (context) => const RecuperarPage(),
};
