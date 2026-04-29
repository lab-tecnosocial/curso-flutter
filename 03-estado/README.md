# Estado

El estado es la información que la app recuerda y que, al cambiar, actualiza automáticamente la UI. Es el concepto más importante de Flutter (y de cualquier framework reactivo).

$$
\text{UI} = f(\text{estado})
$$

La UI **reacciona** al estado. Esto es lo que hace que Flutter (y React) sean frameworks reactivos.

## StatefulWidget

Para que un widget tenga estado interno, debe ser un `StatefulWidget`. Se compone de dos clases: el widget en sí y su estado (State):

```dart
class Contador extends StatefulWidget {
  const Contador({super.key});

  @override
  State<Contador> createState() => _ContadorState();
}

class _ContadorState extends State<Contador> {
  int _conteo = 0;  // estado: una variable interna

  void _incrementar() {
    setState(() {     // setState() le dice a Flutter que redibuje el widget
      _conteo++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('Has presionado el botón $_conteo veces'),
        ElevatedButton(
          onPressed: _incrementar,
          child: const Text('Incrementar'),
        ),
      ],
    );
  }
}
```

Observa:
- El estado vive en `_ContadorState` (por convención las clases de estado empiezan con `_` para indicar que son privadas)
- `setState()` es obligatorio para actualizar la UI. Sin él, el valor cambia pero Flutter no redibuja el widget.
- Nunca actualices el estado directamente fuera de `setState()`

## Contador con dos botones

```dart
class _ContadorState extends State<Contador> {
  int _conteo = 0;

  void _incrementar() {
    setState(() => _conteo++);
  }

  void _decrementar() {
    setState(() => _conteo--);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          icon: const Icon(Icons.remove),
          onPressed: _decrementar,
        ),
        Text('$_conteo', style: const TextStyle(fontSize: 32)),
        IconButton(
          icon: const Icon(Icons.add),
          onPressed: _incrementar,
        ),
      ],
    );
  }
}
```

## Estado con un objeto

El estado no tiene que ser solo un número. Puede ser un objeto completo:

```dart
class _PerfilState extends State<Perfil> {
  Map<String, dynamic> _usuario = {
    'nombre': 'Ana García',
    'activo': false,
    'puntos': 0,
  };

  void _activar() {
    setState(() {
      _usuario['activo'] = !_usuario['activo'];
      _usuario['puntos'] = (_usuario['puntos'] as int) + 10;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(_usuario['nombre']),
        Switch(
          value: _usuario['activo'],
          onChanged: (valor) => setState(() => _usuario['activo'] = valor),
        ),
        Text('Puntos: ${_usuario['puntos']}'),
        ElevatedButton(onPressed: _activar, child: const Text('Activar')),
      ],
    );
  }
}
```

## Estado con una lista (To-do app)

El caso más común: manejar una lista dinámica de elementos:

```dart
class _TodoState extends State<Todo> {
  final List<String> _tareas = [];
  final TextEditingController _controller = TextEditingController();

  void _agregarTarea() {
    if (_controller.text.isNotEmpty) {
      setState(() {
        _tareas.add(_controller.text);
        _controller.clear();
      });
    }
  }

  void _eliminarTarea(int index) {
    setState(() {
      _tareas.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                decoration: const InputDecoration(labelText: 'Nueva tarea'),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.add),
              onPressed: _agregarTarea,
            ),
          ],
        ),
        Expanded(
          child: ListView.builder(
            itemCount: _tareas.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(_tareas[index]),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => _eliminarTarea(index),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
```

Nota: `TextEditingController` es un objeto especial para controlar campos de texto. Permite leer el valor (`_controller.text`) y limpiarlo (`_controller.clear()`).

## initState y dispose

Los `StatefulWidget` tienen un ciclo de vida. Los métodos más importantes son:

```dart
@override
void initState() {
  super.initState();
  // Se ejecuta UNA sola vez cuando el widget se inserta en el árbol.
  // Útil para inicializar controladores, cargar datos, etc.
}

@override
void dispose() {
  // Se ejecuta cuando el widget se elimina del árbol.
  // Siempre libera recursos aquí (controladores, streams, etc.)
  _controller.dispose();
  super.dispose();
}
```

Equivalen a `useEffect` con dependencia vacía `[]` y su función de cleanup en React.

## Ejercicio 3: Tarjeta interactiva

Crea un `StatefulWidget` que muestre una tarjeta de producto con:
- Imagen
- Nombre
- Precio
- Un botón de "Me gusta" (corazón) que cambia de color entre rojo y gris al presionarlo
- Un contador de "Me gusta" que incrementa al presionar

**Reto**: Agrega también un campo de cantidad (con botones `+` y `-`) y muestra el precio total (precio × cantidad).
