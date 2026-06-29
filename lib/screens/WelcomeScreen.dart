import 'package:flutter/material.dart';

class Welcomescreen extends StatelessWidget {
  const Welcomescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(

        decoration: BoxDecoration(
          image: DecorationImage(image: NetworkImage("https://pixabay.com/es/images/download/x-8259351_1920.jpg"),
          fit: BoxFit.cover
          )
        ),

        child: Center(child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

          FilledButton(onPressed:() => Navigator.pushNamed(context, '/Login'), child: Text('Login')),
          ElevatedButton(onPressed:() => Navigator.pushNamed(context, '/Registro'), child: Text('Registro')),

        ],),),
      ),
    );
  }
}