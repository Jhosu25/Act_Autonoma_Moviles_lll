import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class DepositosScreen extends StatefulWidget {
  const DepositosScreen({super.key});

  @override
  State<DepositosScreen> createState() => _DepositosScreenState();
}

class _DepositosScreenState extends State<DepositosScreen> {
  final String url = "https://jritsqmet.github.io/web-api/depositos.json";

  Future<List<dynamic>> leerURL() async {
    final respuesta = await http.get(Uri.parse(url));
    return json.decode(respuesta.body);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Depósitos")),
      body: Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset("assets/image/descarga (1).jpg", height: 120),
          ),
          const Text(
            "Lista de transferencias",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: FutureBuilder<List<dynamic>>(
              future: leerURL(),
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  final data = snapshot.data!;

                  return ListView.builder(
                    itemCount: data.length,
                    itemBuilder: (context, index) {
                      final item = data[index];

                      return ListTile(
                        leading: Image.network(
                          item['detalles']['imagen_comprobante'],
                          width: 50,
                          fit: BoxFit.cover,
                        ),
                        title: Text(item['banco']),
                        subtitle: Text(
                          "Monto: \$${item['monto']}  •  ${item['fecha']}",
                        ),
                        onTap: () => verMas(context, item),
                        trailing: IconButton(
                          icon: const Icon(Icons.warning_amber),
                          onPressed: () => verRiesgo(context, item),
                        ),
                      );
                    },
                  );
                } else if (snapshot.hasError) {
                  return const Center(child: Text("Error al cargar los datos"));
                } else {
                  return const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Cargando data..."),
                      CircularProgressIndicator(),
                    ],
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}

void verMas(BuildContext context, dynamic t) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(t['banco']),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(t['detalles']['imagen_comprobante']),
          const SizedBox(height: 8),
          Text("Monto: \$${t['monto']}"),
          Text("Fecha: ${t['fecha']}"),
          const Divider(),
          Text("Origen: ${t['origen']['nombre']} (${t['origen']['banco_origen']})"),
          Text("Destino: ${t['destino']['nombre']} (${t['destino']['banco_destino']})"),
          const Divider(),
          Text("Método: ${t['detalles']['método_pago']}"),
          Text("Estado: ${t['detalles']['estado']}"),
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

void verRiesgo(BuildContext context, dynamic t) {
  final num monto = num.tryParse(t['monto'].toString()) ?? 0;
  final bool esRiesgo = monto > 2000;

  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(esRiesgo ? "⚠️ Transferencia de riesgo" : "✅ Transferencia segura"),
      content: Text(
        esRiesgo
            ? "El monto \$${monto} supera los \$2000, se considera una transferencia de riesgo."
            : "El monto \$${monto} está dentro del límite seguro (≤ \$2000).",
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Aceptar"),
        ),
      ],
    ),
  );
}
