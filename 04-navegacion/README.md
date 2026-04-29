# Navegación

Las apps reales tienen múltiples pantallas. La navegación en Flutter se maneja con el sistema de rutas y el `Navigator`. Es el equivalente al `react-router` en React, pero viene integrado con Flutter.

## Pantallas como Widgets

Cada pantalla es simplemente un `Widget` (generalmente un `StatelessWidget` o `StatefulWidget`) que devuelve un `Scaffold`:

```dart
class PantallaInicio extends StatelessWidget {
  const PantallaInicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inicio')),
      body: const Center(child: Text('Pantalla de Inicio')),
    );
  }
}

class PantallaDetalle extends StatelessWidget {
  const PantallaDetalle({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalle')),
      body: const Center(child: Text('Pantalla de Detalle')),
    );
  }
}
```

## Navegación básica con Navigator

Flutter usa un modelo de **pila** (*stack*) de pantallas. Puedes empujar (`push`) y remover (`pop`) pantallas:

```dart
// Ir a una nueva pantalla (push)
ElevatedButton(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const PantallaDetalle()),
    );
  },
  child: const Text('Ver Detalle'),
)
```

```dart
// Volver a la pantalla anterior (pop)
ElevatedButton(
  onPressed: () {
    Navigator.pop(context);
  },
  child: const Text('Volver'),
)
```

El `AppBar` agrega automáticamente un botón de volver (`<`) cuando hay una pantalla anterior en la pila.

## Pasar datos entre pantallas

Para pasar datos a la pantalla siguiente, simplemente pásalos como parámetros del constructor:

```dart
class PantallaDetalle extends StatelessWidget {
  final String nombre;
  final String descripcion;

  const PantallaDetalle({
    super.key,
    required this.nombre,
    required this.descripcion,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(nombre)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(descripcion),
      ),
    );
  }
}

// Y se navega pasando los datos:
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => PantallaDetalle(
      nombre: 'Flutter',
      descripcion: 'Un framework increíble',
    ),
  ),
);
```

## Recibir datos de vuelta de una pantalla

Con `async/await` puedes esperar a que la pantalla secundaria devuelva un resultado al cerrarse:

```dart
// En la pantalla que navega
void _abrirFormulario() async {
  final resultado = await Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => const PantallaFormulario()),
  );
  
  if (resultado != null) {
    print('El usuario ingresó: $resultado');
  }
}

// En la pantalla formulario, al cerrar:
Navigator.pop(context, 'Dato que quiero devolver');
```

## Rutas nombradas

Para apps con muchas pantallas, es mejor usar rutas nombradas (similar a las rutas de React Router):

```dart
// En MaterialApp
MaterialApp(
  initialRoute: '/',
  routes: {
    '/': (context) => const PantallaInicio(),
    '/detalle': (context) => const PantallaDetalle(),
    '/perfil': (context) => const PantallaPerfil(),
  },
)

// Navegar con nombre
Navigator.pushNamed(context, '/detalle');

// Navegar y reemplazar (sin poder volver)
Navigator.pushReplacementNamed(context, '/inicio');
```

## BottomNavigationBar

La barra de navegación inferior es el patrón más común en apps móviles:

```dart
class PantallaRaiz extends StatefulWidget {
  const PantallaRaiz({super.key});

  @override
  State<PantallaRaiz> createState() => _PantallaRaizState();
}

class _PantallaRaizState extends State<PantallaRaiz> {
  int _indiceActual = 0;

  final List<Widget> _pantallas = [
    const PantallaInicio(),
    const PantallaBusqueda(),
    const PantallaPerfil(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pantallas[_indiceActual],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indiceActual,
        onTap: (indice) => setState(() => _indiceActual = indice),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Buscar'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
        ],
      ),
    );
  }
}
```

## Drawer (menú lateral)

Alternativa al `BottomNavigationBar`, típica en apps más complejas:

```dart
Scaffold(
  appBar: AppBar(title: const Text('Mi App')),
  drawer: Drawer(
    child: ListView(
      children: [
        const DrawerHeader(
          decoration: BoxDecoration(color: Colors.blue),
          child: Text('Mi App', style: TextStyle(color: Colors.white, fontSize: 24)),
        ),
        ListTile(
          leading: const Icon(Icons.home),
          title: const Text('Inicio'),
          onTap: () => Navigator.pushNamed(context, '/'),
        ),
        ListTile(
          leading: const Icon(Icons.settings),
          title: const Text('Configuración'),
          onTap: () => Navigator.pushNamed(context, '/config'),
        ),
      ],
    ),
  ),
  body: const Center(child: Text('Contenido')),
)
```

## Ejercicio 4: App con navegación

Crea una app con al menos tres pantallas y un `BottomNavigationBar`:
1. **Inicio**: Lista de elementos (cursos, productos, noticias, etc.) con `ListView.builder`
2. **Detalle**: Al tocar un elemento de la lista, navegar a esta pantalla pasando los datos del elemento
3. **Perfil**: Pantalla estática con información del usuario

**Reto**: Agrega un `Drawer` con enlaces a otras dos pantallas: "Acerca de" y "Ajustes".
