import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LoginAdminPage extends StatefulWidget {
  const LoginAdminPage({super.key});

  @override
  State<LoginAdminPage> createState() => _LoginAdminPageState();
}

class _LoginAdminPageState extends State<LoginAdminPage> {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  bool _showPass = false;
  bool _loading = false;

  Future<void> _loginAdmin() async {
    setState(() => _loading = true);

    await Future.delayed(const Duration(seconds: 1));

    setState(() => _loading = false);

    // ✅ GoRouter
    context.go('/panelgeneral');
  }

  void _msg(String t) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(t)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF071B34),
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: 10,
              right: 15,
              child: GestureDetector(
                onTap: () {
                  context.go('/bienvenida'); // ✅ corregido
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.redAccent),
                  ),
                  child: const Row(
                    children: [
                      Text(
                        "ACTIVO",
                        style:
                            TextStyle(color: Colors.white, fontSize: 12),
                      ),
                      SizedBox(width: 6),
                      Icon(Icons.toggle_on,
                          color: Colors.redAccent, size: 20),
                    ],
                  ),
                ),
              ),
            ),

            Center(
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 30),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius:
                            BorderRadius.circular(18),
                      ),
                      child: const Icon(
                        Icons.build,
                        size: 30,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "INGRESO ADMIN",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      "Gestión interna KEMSAC",
                      style: TextStyle(
                          color: Colors.white70,
                          fontSize: 13),
                    ),
                    const SizedBox(height: 40),

                    _buildLabel("EMAIL"),
                    const SizedBox(height: 6),
                    _buildInput(
                      controller: _emailCtrl,
                      hint: "usuario@kemsac.com",
                      icon: Icons.email_outlined,
                      isPassword: false,
                    ),

                    const SizedBox(height: 20),

                    _buildLabel("CONTRASEÑA"),
                    const SizedBox(height: 6),
                    _buildInput(
                      controller: _passCtrl,
                      hint: "••••••••",
                      icon: Icons.lock_outline,
                      isPassword: true,
                    ),

                    const SizedBox(height: 25),

                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed:
                            _loading ? null : _loginAdmin,
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              Colors.transparent,
                          shadowColor:
                              Colors.transparent,
                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(
                                    12),
                          ),
                        ),
                        child: Ink(
                          decoration: BoxDecoration(
                            gradient:
                                const LinearGradient(
                              colors: [
                                Color(0xFFFF0000),
                                Color(0xFFB00020)
                              ],
                            ),
                            borderRadius:
                                BorderRadius.circular(
                                    12),
                          ),
                          child: Container(
                            alignment: Alignment.center,
                            child: _loading
                                ? const CircularProgressIndicator(
                                    color: Colors.white,
                                  )
                                : const Text(
                                    "INICIAR SESIÓN  →",
                                    style: TextStyle(
                                      fontWeight:
                                          FontWeight.bold,
                                      fontSize: 15,
                                      color:
                                          Colors.white,
                                    ),
                                  ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white70,
          fontSize: 11,
          letterSpacing: 1,
        ),
      ),
    );
  }

  Widget _buildInput({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    required bool isPassword,
  }) {
    return TextField(
      controller: controller,
      obscureText: isPassword ? !_showPass : false,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle:
            const TextStyle(color: Colors.white38),
        prefixIcon:
            Icon(icon, color: Colors.white54),
        suffixIcon: isPassword
            ? IconButton(
                icon: Icon(
                  _showPass
                      ? Icons.visibility
                      : Icons.visibility_off,
                  color: Colors.white54,
                ),
                onPressed: () =>
                    setState(() =>
                        _showPass = !_showPass),
              )
            : null,
        filled: true,
        fillColor:
            Colors.white.withOpacity(0.05),
        border: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(12),
        ),
      ),
    );
  }
}