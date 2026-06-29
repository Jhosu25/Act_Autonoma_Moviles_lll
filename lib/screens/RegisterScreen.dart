import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Registerscreen extends StatefulWidget {
  const Registerscreen({super.key});

  @override
  State<Registerscreen> createState() => _RegisterscreenState();
}

class _RegisterscreenState extends State<Registerscreen> {
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController nick = TextEditingController();
  bool cargando = false;

  Future<void> registro() async {
    if (email.text.isEmpty || password.text.isEmpty || nick.text.isEmpty) {
      _mensaje("Error", "Todos los campos son obligatorios");
      return;
    }
    setState(() => cargando = true);
    try {
      final cred = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email.text.trim(),
        password: password.text.trim(),
      );
      await cred.user?.updateDisplayName(nick.text.trim());
      if (mounted) {
        _mensaje("Éxito", "Cuenta creada correctamente.");
      }
    } on FirebaseAuthException catch (e) {
      _mensaje("Error", e.message ?? "No se pudo crear la cuenta");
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
              TextField(
                controller: nick,
                decoration: const InputDecoration(labelText: "Nick"),
              ),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: cargando ? null : registro,
                icon: const Icon(Icons.app_registration),
                label: Text(cargando ? "Creando..." : "Registro"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
