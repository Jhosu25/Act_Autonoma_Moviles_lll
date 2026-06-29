import 'package:flutter/material.dart';

class MenuEjercicios extends StatelessWidget {
  const MenuEjercicios({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ejercicios")),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FilledButton.icon(
              icon: const Icon(Icons.account_balance),
              label: const Text("Depósitos"),
              onPressed: () => Navigator.pushNamed(context, "/Depositos"),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              icon: const Icon(Icons.tv),
              label: const Text("Series (Lista Externa)"),
              onPressed: () => Navigator.pushNamed(context, "/Series"),
            ),
          ],
        ),
      ),
    );
  }
}
