import 'package:app_11/screens/DetailsScreen.dart';
import 'package:app_11/screens/LoginScreen.dart';
import 'package:app_11/screens/ReadScreen.dart';
import 'package:app_11/screens/RegisterScreen.dart';
import 'package:app_11/screens/SaveScreen.dart';
import 'package:app_11/screens/WelcomeScreen.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final supabase = Supabase.instance.client;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://ttvxythbrvjpalkialio.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InR0dnh5dGhicnZqcGFsa2lhbGlvIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODA0MjEyNzEsImV4cCI6MjA5NTk5NzI3MX0.vDj_MYwSH-YRGg2lZp0-h_pUAlBLtNCXHBlHVIzOTl8',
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
