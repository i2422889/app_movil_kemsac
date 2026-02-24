import 'package:dio/dio.dart';

class ApiService {
  // =========================
  // URL BASE DEL BACKEND
  // =========================
  // SOLO debe llegar hasta /api
  // NO pongas /auth/loginadmin aquí
  final String baseUrl = 'http://localhost:3000/api';
  // Si no usas emulador, puedes usar:
  // final String baseUrl = 'http://10.0.2.2:3000/api';

  late Dio dio;

  // =========================
  // CONSTRUCTOR
  // =========================
  // Aquí se inicializa Dio una sola vez
  ApiService() {
    dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {'Content-Type': 'application/json'},
      ),
    );
  }

  // =========================
  // LOGIN ADMIN
  // =========================
  // Envía email y password al backend
  Future<Map<String, dynamic>> loginAdmin({
    required String usuario,
    required String password,
  }) async {
    try {
      final response = await dio.post(
        '/auth/loginadmin', // coincide con tu server
        data: {
          'email': usuario, // el backend espera email
          'password': password,
        },
      );

      return response.data;
    } on DioException catch (e) {
      return {
        'success': false,
        'message': e.response?.data['message'] ?? 'Error en login admin',
      };
    }
  }

  // =========================
  // REGISTRAR NUEVO ADMIN
  // =========================
  // Inserta un nuevo admin en la BD
  Future<Map<String, dynamic>> registerAdmin({
    required String nombre,
    required String email,
    required String password,
    required String telefono,
  }) async {
    try {
      final response = await dio.post(
        '/auth/registeradmin', // ✅ CORRECTO
        data: {
          'nombre': nombre,
          'email': email,
          'password': password,
          'telefono': telefono,
        },
      );

      return response.data;
    } catch (e) {
      return {'success': false, 'message': 'Error al registrar'};
    }
  }

  // =========================
  // RECUPERAR CONTRASEÑA
  // =========================
  Future<Map<String, dynamic>> recuperarPassword({
    required String email,
  }) async {
    try {
      final response = await dio.post(
        '/auth/passwordrecupere',
        data: {'email': email},
      );

      return response.data;
    } on DioException catch (e) {
      return {
        'success': false,
        'message':
            e.response?.data['message'] ?? 'Error al recuperar contraseña',
      };
    }
  }
}
