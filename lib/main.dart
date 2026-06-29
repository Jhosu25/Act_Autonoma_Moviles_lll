import 'package:app_11/screens/DetailsScreen.dart';
import 'package:app_11/screens/LoginScreen.dart';
import 'package:app_11/screens/ReadScreen.dart';
import 'package:app_11/screens/RegisterScreen.dart';
import 'package:app_11/screens/SaveScreen.dart';
import 'package:app_11/screens/WelcomeScreen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const AppFire());
}

class AppFire extends StatelessWidget {
  const AppFire({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark(),
      initialRoute: "/",
      routes: {
        "/": (context) => Welcomescreen(),
        "/Login": (context) => Loginscreen(),
        "/Registro": (context) => Registerscreen(),
        "/Guardar": (context) => Savescreen(),
        "/Leer": (context) => Readscreen(),
        "/Detalles": (context) => Detailsscreen(),
      },
    );
  }
}
