import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class SeriesScreen extends StatelessWidget {
  const SeriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Externo")),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              "Lista Externa",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: listaExterna(context)),
        ],
      ),
    );
  }
}

Future<List<dynamic>> leerURL(String url) async {
  final respuesta = await http.get(Uri.parse(url));
  return json.decode(respuesta.body);
}

Widget listaExterna(BuildContext context) {
  const String url = "https://jritsqmet.github.io/web-api/series.json";

  return FutureBuilder<List<dynamic>>(
    future: leerURL(url),
    builder: (context, snapshot) {
      if (snapshot.hasData) {
        final data = snapshot.data!;

        return ListView.builder(
          itemCount: data.length,
          itemBuilder: (context, index) {
            final item = data[index];

            return ListTile(
              title: Text(item['titulo']),
              subtitle: Text("Descripción: ${item['descripcion']}"),
              leading: Image.network(item['info']['imagen']),

              onTap: () => verMas(context, item),
            );
          },
        );
      } else if (snapshot.hasError) {
        return const Center(child: Text("Error al cargar los datos"));
      } else {
        return const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("No hay data"),
            CircularProgressIndicator(),
          ],
        );
      }
    },
  );
}

void verMas(BuildContext context, dynamic serie) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(serie['titulo']),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.network(serie['info']['imagen']),
          const SizedBox(height: 8),
          Text("Año: ${serie['anio']}"),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cerrar"),
        ),
      ],
    ),
  );
}
