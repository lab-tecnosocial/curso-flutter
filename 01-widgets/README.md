# Widgets

## Instalar Flutter y crear apps

Para desarrollar Flutter localmente necesitamos:

- [Flutter SDK](https://docs.flutter.dev/get-started/install). El entorno completo (incluye Dart). Instalar según tu sistema operativo.
- [Android Studio](https://developer.android.com/studio) o [Xcode](https://developer.apple.com/xcode/) (solo macOS). Para los emuladores y el toolchain de compilación.
- [VS Code](https://code.visualstudio.com/) con la extensión [Flutter](https://marketplace.visualstudio.com/items?itemName=Dart-Code.flutter). El editor recomendado.

Verificar la instalación:

```shell
flutter doctor
```

Esto muestra si algo falta en tu entorno. Sigue las instrucciones hasta que no haya errores críticos.

Una vez instalado, crear un nuevo proyecto:

```shell
flutter create mi_app
cd mi_app
```

Abres el proyecto con VS Code y verás la siguiente estructura:

```shell
.
├── android/          # Código nativo Android (no tocar)
├── ios/              # Código nativo iOS (no tocar)
├── lib/
│   └── main.dart     # Punto de entrada de tu app ← aquí trabajarás
├── test/             # Tests automáticos
├── pubspec.yaml      # Equivalente a package.json (dependencias y config)
└── pubspec.lock      # Versiones exactas de dependencias
```

Los elementos principales:
- `lib/main.dart`: Aquí empieza tu app. Contiene la función `main()` y el widget raíz.
- `pubspec.yaml`: Aquí declaras las dependencias (paquetes), los assets (imágenes, fuentes), y el nombre de la app.

Para correr la app, primero abre un emulador (desde Android Studio o VS Code), luego:

```shell
flutter run
```

O desde VS Code presiona `F5` con un emulador abierto.

Si no puedes instalar el entorno, puedes usar [DartPad](https://dartpad.dev) para experimentar con widgets básicos en el navegador.

---

## ¿Qué es un Widget?

En Flutter **todo es un Widget**: textos, botones, imágenes, espaciados, colores, filas, columnas... incluso la app entera es un widget.

Un widget es simplemente una clase de Dart que describe una parte de la UI. Son como los elementos de HTML, pero mucho más poderosos porque combinan apariencia y comportamiento.

El `main.dart` más simple posible:

```dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Mi primera app')),
        body: const Center(
          child: Text('Hola mundo'),
        ),
      ),
    );
  }
}
```

Observa:
- `main()` es el punto de entrada. Llama a `runApp()` con el widget raíz.
- `MaterialApp` configura la app con el estilo de Material Design (Google).
- `Scaffold` provee la estructura básica de una pantalla: `appBar`, `body`, `floatingActionButton`, etc.
- `Center` centra su hijo en la pantalla.
- `Text` muestra un texto.

## StatelessWidget vs StatefulWidget

Hay dos tipos de widgets:

**StatelessWidget**: No tiene estado. Se dibuja una vez y no cambia a menos que sus datos externos cambien. Igual que un componente funcional sin hooks en React.

```dart
class MiTarjeta extends StatelessWidget {
  final String titulo;
  final String descripcion;

  const MiTarjeta({
    super.key,
    required this.titulo,
    required this.descripcion,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(titulo, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text(descripcion),
          ],
        ),
      ),
    );
  }
}
```

**StatefulWidget**: Tiene estado interno que puede cambiar y redibujarse. Lo veremos en detalle en la sección de estado.

## Árbol de Widgets

Al igual que HTML tiene un árbol de elementos, Flutter tiene un árbol de widgets. Cada widget puede tener hijos (`child` para uno solo, `children` para varios):

```dart
Scaffold(
  body: Column(             // Columna con varios hijos
    children: [
      Text('Título'),
      Text('Subtítulo'),
      ElevatedButton(
        onPressed: () {},
        child: Text('Clic'),
      ),
    ],
  ),
)
```

## Widgets básicos

### Text

```dart
Text('Hola mundo')
Text(
  'Texto con estilo',
  style: TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: Colors.blue,
  ),
)
```

### Image

```dart
// Imagen de internet
Image.network('https://picsum.photos/200')

// Imagen local (debe declararse en pubspec.yaml)
Image.asset('assets/mi_imagen.png')
```

### Icon

```dart
Icon(Icons.star, color: Colors.amber, size: 32)
Icon(Icons.favorite, color: Colors.red)
```

### ElevatedButton

```dart
ElevatedButton(
  onPressed: () {
    print('Botón presionado');
  },
  child: const Text('Presionar'),
)
```

### TextButton y OutlinedButton

```dart
TextButton(
  onPressed: () {},
  child: const Text('Texto'),
)

OutlinedButton(
  onPressed: () {},
  child: const Text('Contorno'),
)
```

### TextField (campo de texto)

```dart
TextField(
  decoration: InputDecoration(
    labelText: 'Nombre',
    hintText: 'Escribe tu nombre',
    border: OutlineInputBorder(),
  ),
  onChanged: (valor) {
    print('Escribiste: $valor');
  },
)
```

## Ejercicio 1

Crea una nueva app de Flutter y en `main.dart` construye una tarjeta de perfil que muestre:
- Una imagen (de internet con `Image.network`)
- El nombre de una persona
- Una breve descripción
- Un botón de "Seguir"

Todos dentro de un `Scaffold` con un `AppBar` con el título "Perfil".
