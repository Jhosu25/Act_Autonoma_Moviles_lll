import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  bool cargando = false;

  Future<void> login() async {
    setState(() => cargando = true);
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email.text.trim(),
        password: password.text.trim(),
      );
      if (mounted) {
        _mensaje("Éxito", "Sesión iniciada correctamente.");
      }
    } on FirebaseAuthException catch (e) {
      _mensaje("Error", e.message ?? "No se pudo iniciar sesión");
    } catch (e) {
      _mensaje("Error", "Ocurrió un error inesperado");
    } finally {
      if (mounted) setState(() => cargando = false);
    }
  }

  void _mensaje(String titulo, String contenido) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(titulo),
        content: Text(contenido),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Aceptar"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SizedBox(
          width: 300,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: email,
                decoration: const InputDecoration(labelText: "Correo"),
              ),
              TextField(
                controller: password,
                obscureText: true,
                decoration: const InputDecoration(labelText: "Contraseña"),
              ),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: cargando ? null : login,
                icon: const Icon(Icons.login),
                label: Text(cargando ? "Ingresando..." : "Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
