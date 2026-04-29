// Demo: consumo de la API de Rick and Morty
// Requiere agregar en pubspec.yaml:
//   dependencies:
//     http: ^1.2.0

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rick & Morty',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const PantallaPersonajes(),
    );
  }
}

// Modelo
class Personaje {
  final int id;
  final String nombre;
  final String estado;
  final String especie;
  final String imagen;

  const Personaje({
    required this.id,
    required this.nombre,
    required this.estado,
    required this.especie,
    required this.imagen,
  });

  factory Personaje.fromJson(Map<String, dynamic> json) {
    return Personaje(
      id: json['id'],
      nombre: json['name'],
      estado: json['status'],
      especie: json['species'],
      imagen: json['image'],
    );
  }
}

// Función de API
Future<List<Personaje>> obtenerPersonajes() async {
  final respuesta = await http.get(
    Uri.parse('https://rickandmortyapi.com/api/character'),
  );

  if (respuesta.statusCode == 200) {
    final datos = jsonDecode(respuesta.body);
    final resultados = datos['results'] as List;
    return resultados.map((json) => Personaje.fromJson(json)).toList();
  } else {
    throw Exception('Error al cargar personajes');
  }
}

// Pantalla principal
class PantallaPersonajes extends StatefulWidget {
  const PantallaPersonajes({super.key});

  @override
  State<PantallaPersonajes> createState() => _PantallaPersonajesState();
}

class _PantallaPersonajesState extends State<PantallaPersonajes> {
  late Future<List<Personaje>> _futurePersonajes;

  @override
  void initState() {
    super.initState();
    _futurePersonajes = obtenerPersonajes();
  }

  Color _colorEstado(String estado) {
    switch (estado.toLowerCase()) {
      case 'alive':
        return Colors.green;
      case 'dead':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Rick & Morty'),
      ),
      body: FutureBuilder<List<Personaje>>(
        future: _futurePersonajes,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 48, color: Colors.red),
                  const SizedBox(height: 8),
                  Text('Error: ${snapshot.error}'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => setState(() {
                      _futurePersonajes = obtenerPersonajes();
                    }),
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          }

          final personajes = snapshot.data!;
          return GridView.builder(
            padding: const EdgeInsets.all(8),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 0.75,
            ),
            itemCount: personajes.length,
            itemBuilder: (context, index) {
              final p = personajes[index];
              return Card(
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PantallaDetalle(personaje: p),
                      ),
                    );
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Image.network(
                          p.imagen,
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              p.nombre,
                              style: const TextStyle(fontWeight: FontWeight.bold),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Row(
                              children: [
                                Icon(Icons.circle, size: 10, color: _colorEstado(p.estado)),
                                const SizedBox(width: 4),
                                Text(p.estado, style: const TextStyle(fontSize: 12)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

// Pantalla de detalle
class PantallaDetalle extends StatelessWidget {
  final Personaje personaje;

  const PantallaDetalle({super.key, required this.personaje});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(personaje.nombre)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(personaje.imagen, width: double.infinity, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(personaje.nombre,
                      style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(height: 8),
                  _InfoFila('Estado', personaje.estado),
                  _InfoFila('Especie', personaje.especie),
                  _InfoFila('ID', '${personaje.id}'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoFila extends StatelessWidget {
  final String etiqueta;
  final String valor;

  const _InfoFila(this.etiqueta, this.valor);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text('$etiqueta: ', style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(valor),
        ],
      ),
    );
  }
}
