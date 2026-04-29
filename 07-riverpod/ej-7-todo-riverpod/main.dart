// Demo: To-do app con Riverpod
// Requiere agregar en pubspec.yaml:
//   dependencies:
//     flutter_riverpod: ^2.6.0

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(
    const ProviderScope(
      child: MiApp(),
    ),
  );
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todo con Riverpod',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const PantallaTodo(),
    );
  }
}

// ─── Modelo ───────────────────────────────────────────────────────────────────

class Tarea {
  final String id;
  final String titulo;
  final bool completada;

  const Tarea({
    required this.id,
    required this.titulo,
    this.completada = false,
  });

  Tarea copyWith({String? titulo, bool? completada}) {
    return Tarea(
      id: id,
      titulo: titulo ?? this.titulo,
      completada: completada ?? this.completada,
    );
  }
}

// ─── Notifier ────────────────────────────────────────────────────────────────

class TareasNotifier extends StateNotifier<List<Tarea>> {
  TareasNotifier() : super([]);

  void agregar(String titulo) {
    state = [
      ...state,
      Tarea(id: DateTime.now().toIso8601String(), titulo: titulo),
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

// ─── Providers ───────────────────────────────────────────────────────────────

final tareasProvider =
    StateNotifierProvider<TareasNotifier, List<Tarea>>((ref) {
  return TareasNotifier();
});

final filtroProvider = StateProvider<String>((ref) => 'todas');

final tareasFiltradas = Provider<List<Tarea>>((ref) {
  final tareas = ref.watch(tareasProvider);
  final filtro = ref.watch(filtroProvider);
  switch (filtro) {
    case 'pendientes':
      return tareas.where((t) => !t.completada).toList();
    case 'completadas':
      return tareas.where((t) => t.completada).toList();
    default:
      return tareas;
  }
});

// ─── UI ──────────────────────────────────────────────────────────────────────

class PantallaTodo extends ConsumerStatefulWidget {
  const PantallaTodo({super.key});

  @override
  ConsumerState<PantallaTodo> createState() => _PantallaTodoState();
}

class _PantallaTodoState extends ConsumerState<PantallaTodo> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _agregar() {
    if (_controller.text.trim().isNotEmpty) {
      ref.read(tareasProvider.notifier).agregar(_controller.text.trim());
      _controller.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final tareas = ref.watch(tareasFiltradas);
    final filtro = ref.watch(filtroProvider);
    final notifier = ref.read(tareasProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Mis Tareas'),
      ),
      body: Column(
        children: [
          // Campo de entrada
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    onSubmitted: (_) => _agregar(),
                    decoration: const InputDecoration(
                      labelText: 'Nueva tarea',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: _agregar,
                  child: const Icon(Icons.add),
                ),
              ],
            ),
          ),

          // Filtros
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'todas', label: Text('Todas')),
                ButtonSegment(value: 'pendientes', label: Text('Pendientes')),
                ButtonSegment(value: 'completadas', label: Text('Completadas')),
              ],
              selected: {filtro},
              onSelectionChanged: (sel) {
                ref.read(filtroProvider.notifier).state = sel.first;
              },
            ),
          ),

          const SizedBox(height: 8),

          // Lista de tareas
          Expanded(
            child: tareas.isEmpty
                ? const Center(
                    child: Text(
                      'No hay tareas',
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                : ListView.builder(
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
                            decoration: tarea.completada
                                ? TextDecoration.lineThrough
                                : null,
                            color: tarea.completada ? Colors.grey : null,
                          ),
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline, color: Colors.red),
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
