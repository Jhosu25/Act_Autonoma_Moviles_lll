import 'package:flutter/material.dart';

class Registerscreen extends StatelessWidget {
  const Registerscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: SizedBox(width: 300, child: formulario())),
    );
  }
}

Widget formulario() {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController nick = TextEditingController();

  return (Column(
    mainAxisSize: MainAxisSize.min,
    children: [

      TextField(
        controller: email,
      ),

      TextField(
        controller: password,

        obscureText: true,
      ),

      TextField(
        controller: nick,
      ),

      ElevatedButton.icon(onPressed: () => (), label: Text('Registro'),
      icon: Icon(Icons.app_registration),),
    ],
  ));
}