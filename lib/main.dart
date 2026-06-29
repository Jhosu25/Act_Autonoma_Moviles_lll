import 'package:app_11/screens/DetailsScreen.dart';
import 'package:app_11/screens/LoginScreen.dart';
import 'package:app_11/screens/ReadScreen.dart';
import 'package:app_11/screens/RegisterScreen.dart';
import 'package:app_11/screens/SaveScreen.dart';
import 'package:app_11/screens/WelcomeScreen.dart';
import 'package:app_11/screens/MenuEjercicios.dart';
import 'package:app_11/screens/DepositosScreen.dart';
import 'package:app_11/screens/SeriesScreen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const AppFire());
}

class AppFire extends StatelessWidget {
  const AppFire({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      theme: ThemeData.dark(),

      initialRoute: "/Ejercicios",

      routes: {
        "/": (context) => Welcomescreen(),
        "/Login": (context) => Loginscreen(),
        "/Registro": (context) => Registerscreen(),
        "/Guardar": (context) => Savescreen(),
        "/Leer": (context) => Readscreen(),
        "/Detalles": (context) => Detailsscreen(),

        "/Ejercicios": (context) => const MenuEjercicios(),
        "/Depositos": (context) => const DepositosScreen(),
        "/Series": (context) => const SeriesScreen(),
      },
    );
  }
}
