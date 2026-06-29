import 'package:flutter/material.dart';

class Savescreen extends StatelessWidget {
  const Savescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(child: formulario()),
    );
  }
}

Widget formulario() {
  TextEditingController placa = TextEditingController();
  TextEditingController marca = TextEditingController();
  TextEditingController precio = TextEditingController();
  return (Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      TextField(controller: placa),
      TextField(controller: marca),
      TextField(controller: precio),

      FilledButton(onPressed: () => (), child: Text('Guardar')),
    ],
  ));
}
