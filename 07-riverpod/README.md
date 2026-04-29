# Riverpod: Gestión de Estado Global

Hasta ahora hemos manejado el estado con `setState`, que funciona bien para el estado local de un widget. Pero cuando múltiples pantallas necesitan compartir el mismo estado (ej: el usuario autenticado, el carrito de compras, los datos de la API), necesitamos una solución de **estado global**.

El equivalente a Redux en React es **Riverpod** en Flutter. Es la solución de gestión de estado más popular y recomendada en 2026.

## ¿Por qué Riverpod?

- Estado accesible desde cualquier parte de la app sin pasar props a mano
- Separación clara entre lógica y UI
- Excelente soporte para estado asíncrono (APIs, bases de datos)
- Tipado fuerte y seguro
- Sin `BuildContext` para leer el estado

## Instalación

```yaml
# pubspec.yaml
dependencies:
  flutter_riverpod: ^2.6.0
```

```shell
flutter pub get
```

## Configuración inicial

Envuelve toda la app en un `ProviderScope`:

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(
    const ProviderScope(  // obligatorio: habilita Riverpod en la app
      child: MiApp(),
    ),
  );
}
```

## Provider: estado de solo lectura

El `Provider` más simple provee un valor estático que no cambia:

```dart
// Define el provider (fuera de cualquier widget)
final saludoProvider = Provider<String>((ref) {
  return '¡Hola desde Riverpod!';
});

// Usa el provider en un widget (cambia StatelessWidget por ConsumerWidget)
class MiWidget extends ConsumerWidget {
  const MiWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final saludo = ref.watch(saludoProvider); // leer el provider
    return Text(saludo);
  }
}
```

## StateNotifierProvider: estado mutable

Para estado que cambia, usamos `StateNotifier` + `StateNotifierProvider`. Equivale a un reducer de Redux:

```dart
// 1. La clase de estado (simple o compleja)
class ContadorNotifier extends StateNotifier<int> {
  ContadorNotifier() : super(0); // estado inicial

  void incrementar() => state++;
  void decrementar() => state--;
  void resetear() => state = 0;
}

// 2. El provider
final contadorProvider = StateNotifierProvider<ContadorNotifier, int>((ref) {
  return ContadorNotifier();
});

// 3. Usarlo en un widget
class ContadorWidget extends ConsumerWidget {
  const ContadorWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final conteo = ref.watch(contadorProvider);
    final notifier = ref.read(contadorProvider.notifier);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(icon: const Icon(Icons.remove), onPressed: notifier.decrementar),
        Text('$conteo', style: const TextStyle(fontSize: 32)),
        IconButton(icon: const Icon(Icons.add), onPressed: notifier.incrementar),
      ],
    );
  }
}
```

## To-do app con Riverpod

Un ejemplo más completo con una lista de tareas:

```dart
// Modelo
class Tarea {
  final String id;
  final String titulo;
  final bool completada;

  const Tarea({required this.id, required this.titulo, this.completada = false});

  Tarea copyWith({String? titulo, bool? completada}) {
    return Tarea(
      id: id,
      titulo: titulo ?? this.titulo,
      completada: completada ?? this.completada,
    );
  }
}

// Notifier
class TareasNotifier extends StateNotifier<List<Tarea>> {
  TareasNotifier() : super([]);

  void agregar(String titulo) {
    state = [
      ...state,
      Tarea(id: DateTime.now().toString(), titulo: titulo),
    ];
  }

  void toggleCompletar(String id) {
    state = state.map((t) {
      return t.id == id ? t.copyWith(completada: !t.completada) : t;
    }).toList();
  }

  void eliminar(String id) {
    state = state.where((t) => t.id != id).toList();
  }
}

// Provider
final tareasProvider = StateNotifierProvider<TareasNotifier, List<Tarea>>((ref) {
  return TareasNotifier();
});

// Provider derivado (filtra solo las completadas)
final tareasCompletadasProvider = Provider<List<Tarea>>((ref) {
  return ref.watch(tareasProvider).where((t) => t.completada).toList();
});
```

```dart
// UI
class PantallaTareas extends ConsumerWidget {
  const PantallaTareas({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tareas = ref.watch(tareasProvider);
    final notifier = ref.read(tareasProvider.notifier);
    final controller = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Mis Tareas')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(labelText: 'Nueva tarea'),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    if (controller.text.isNotEmpty) {
                      notifier.agregar(controller.text);
                      controller.clear();
                    }
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: tareas.length,
              itemBuilder: (context, index) {
                final tarea = tareas[index];
                return ListTile(
                  leading: Checkbox(
                    value: tarea.completada,
                    onChanged: (_) => notifier.toggleCompletar(tarea.id),
                  ),
                  title: Text(
                    tarea.titulo,
                    style: TextStyle(
                      decoration: tarea.completada ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => notifier.eliminar(tarea.id),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
```

## FutureProvider: estado asíncrono

Para datos de APIs, Riverpod tiene `FutureProvider` que combina `FutureBuilder` con la gestión de estado:

```dart
// Provider asíncrono
final pokemonsProvider = FutureProvider<List<Pokemon>>((ref) async {
  return await obtenerPokemons(); // tu función de la sección anterior
});

// Widget
class PantallaPokemons extends ConsumerWidget {
  const PantallaPokemons({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncPokemons = ref.watch(pokemonsProvider);

    return asyncPokemons.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(child: Text('Error: $error')),
      data: (pokemons) => ListView.builder(
        itemCount: pokemons.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Image.network(pokemons[index].imagen),
            title: Text(pokemons[index].nombre),
          );
        },
      ),
    );
  }
}
```

## ref.watch vs ref.read

- `ref.watch(provider)`: escucha cambios y redibuja el widget cuando el estado cambia. Solo dentro de `build()`.
- `ref.read(provider)`: lee el valor una vez sin suscribirse. Usar en event handlers (botones, etc.).
- `ref.read(provider.notifier)`: accede a los métodos del `StateNotifier`.

## Ejercicio 7: App completa con Riverpod

Refactoriza el ejercicio de la sección anterior para usar Riverpod:

1. Mueve la lógica de la API a un `FutureProvider`
2. Si tienes filtros o búsqueda, crea providers derivados
3. Crea un `StateNotifierProvider` para manejar los favoritos del usuario (agrega/elimina elementos de una lista de favoritos)
4. Muestra la lista de favoritos en la pantalla de Perfil

**Reto**: Persiste los favoritos en `SharedPreferences`. Para esto, crea un método `cargarFavoritos()` en el `StateNotifier` que se llame en el `initState` o en el constructor del notifier.
