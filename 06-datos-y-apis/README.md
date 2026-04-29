# Datos y APIs

Las apps reales necesitan obtener datos de internet. En Flutter esto se hace con el paquete `http` o `dio`, combinado con `FutureBuilder` o `StreamBuilder` para mostrar los datos en la UI.

## Agregar el paquete http

En `pubspec.yaml`:

```yaml
dependencies:
  http: ^1.2.0
```

Ejecutar:

```shell
flutter pub get
```

## Modelo de datos (clase Dart)

Antes de consumir una API, es buena práctica crear una clase que represente los datos. Equivale a definir un tipo en TypeScript:

```dart
class Pokemon {
  final int id;
  final String nombre;
  final String imagen;
  final List<String> tipos;

  const Pokemon({
    required this.id,
    required this.nombre,
    required this.imagen,
    required this.tipos,
  });

  // Crear un Pokemon desde un Map (JSON parseado)
  factory Pokemon.fromJson(Map<String, dynamic> json) {
    return Pokemon(
      id: json['id'],
      nombre: json['name'],
      imagen: json['sprites']['front_default'] ?? '',
      tipos: (json['types'] as List)
          .map((t) => t['type']['name'] as String)
          .toList(),
    );
  }
}
```

## Función para consumir la API

```dart
import 'dart:convert';
import 'package:http/http.dart' as http;

Future<List<Pokemon>> obtenerPokemons() async {
  final respuesta = await http.get(
    Uri.parse('https://pokeapi.co/api/v2/pokemon?limit=20'),
  );

  if (respuesta.statusCode == 200) {
    final datos = jsonDecode(respuesta.body);
    final resultados = datos['results'] as List;
    
    // Por cada resultado, obtener el detalle
    final futures = resultados.map((item) async {
      final detalle = await http.get(Uri.parse(item['url']));
      return Pokemon.fromJson(jsonDecode(detalle.body));
    });
    
    return Future.wait(futures);
  } else {
    throw Exception('Error al cargar los datos: ${respuesta.statusCode}');
  }
}
```

## FutureBuilder: mostrar datos asíncronos

`FutureBuilder` es el widget que escucha un `Future` y redibuja la UI según el estado (cargando, error, datos):

```dart
FutureBuilder<List<Pokemon>>(
  future: obtenerPokemons(),
  builder: (context, snapshot) {
    // Cargando
    if (snapshot.connectionState == ConnectionState.waiting) {
      return const Center(child: CircularProgressIndicator());
    }

    // Error
    if (snapshot.hasError) {
      return Center(
        child: Text('Error: ${snapshot.error}'),
      );
    }

    // Datos listos
    final pokemons = snapshot.data!;
    return ListView.builder(
      itemCount: pokemons.length,
      itemBuilder: (context, index) {
        final pokemon = pokemons[index];
        return ListTile(
          leading: Image.network(pokemon.imagen),
          title: Text(pokemon.nombre),
          subtitle: Text(pokemon.tipos.join(', ')),
        );
      },
    );
  },
)
```

El `snapshot` tiene estos estados:
- `ConnectionState.waiting`: esperando el resultado
- `snapshot.hasError`: hubo un error
- `snapshot.hasData`: los datos llegaron correctamente

## Evitar rellamar la API en cada redibujado

Un error común es pasar el `Future` directamente al `FutureBuilder` como una llamada de función, lo que causa que se ejecute en cada redibujado. La solución es guardarlo en el estado:

```dart
class _PantallaState extends State<Pantalla> {
  late Future<List<Pokemon>> _futurePokemons;

  @override
  void initState() {
    super.initState();
    _futurePokemons = obtenerPokemons(); // se llama UNA sola vez
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Pokemon>>(
      future: _futurePokemons, // usamos la variable, no la función
      builder: (context, snapshot) { /* ... */ },
    );
  }
}
```

## Búsqueda dinámica con estado + API

Combinando `TextField`, `setState` y `FutureBuilder`:

```dart
class _BusquedaState extends State<Busqueda> {
  String _consulta = '';
  Future<List<dynamic>>? _resultados;

  void _buscar(String texto) {
    setState(() {
      _consulta = texto;
      _resultados = buscarEnApi(texto);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          onChanged: _buscar,
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.search),
            labelText: 'Buscar...',
          ),
        ),
        if (_resultados != null)
          Expanded(
            child: FutureBuilder(
              future: _resultados,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (!snapshot.hasData) return const SizedBox();
                // mostrar resultados...
                return ListView(); 
              },
            ),
          ),
      ],
    );
  }
}
```

## Persistencia local con SharedPreferences

Para guardar datos simples (ajustes, sesión, etc.) sin una base de datos:

```yaml
# pubspec.yaml
dependencies:
  shared_preferences: ^2.3.0
```

```dart
import 'package:shared_preferences/shared_preferences.dart';

// Guardar
Future<void> guardarNombre(String nombre) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('nombre', nombre);
}

// Leer
Future<String> leerNombre() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('nombre') ?? 'Sin nombre';
}

// Eliminar
Future<void> eliminarNombre() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.remove('nombre');
}
```

## Ejercicio 6

Crea una app que consuma una API pública de tu elección. Algunas opciones:
- [PokéAPI](https://pokeapi.co): Pokémon
- [Rick and Morty API](https://rickandmortyapi.com): Personajes
- [JSONPlaceholder](https://jsonplaceholder.typicode.com): Posts y usuarios de prueba
- [Open Meteo](https://open-meteo.com): Clima

La app debe tener:
1. Una pantalla principal con `ListView` o `GridView` que muestre los datos de la API usando `FutureBuilder`
2. Un indicador de carga (`CircularProgressIndicator`) mientras se espera
3. Un mensaje de error si la petición falla
4. Al tocar un elemento, navegar a una pantalla de detalle con más información

**Reto**: Guarda en `SharedPreferences` el último elemento que el usuario visitó y muéstralo destacado en la pantalla principal.
