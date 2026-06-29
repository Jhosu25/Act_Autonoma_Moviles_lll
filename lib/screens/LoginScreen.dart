import 'package:flutter/material.dart';

class Loginscreen extends StatelessWidget {
  const Loginscreen({super.key});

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

      ElevatedButton.icon(onPressed: () => (), label: Text('Login'),
      icon: Icon(Icons.login),),
    ],
  ));
}
