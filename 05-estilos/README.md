# Estilos y Temas

En Flutter, el estilo se aplica directamente en los widgets mediante propiedades como `style`, `decoration`, y `theme`. No hay CSS separado: todo convive en Dart.

## TextStyle

Para estilizar texto:

```dart
Text(
  'Título principal',
  style: TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: Colors.deepPurple,
    letterSpacing: 1.2,
    fontStyle: FontStyle.italic,
    decoration: TextDecoration.underline,
  ),
)
```

## BoxDecoration

Para estilizar `Container` y otros widgets con un fondo:

```dart
Container(
  width: double.infinity,
  padding: const EdgeInsets.all(16),
  decoration: BoxDecoration(
    color: Colors.blue.shade50,
    borderRadius: BorderRadius.circular(16),
    border: Border.all(color: Colors.blue, width: 2),
    boxShadow: [
      BoxShadow(
        color: Colors.blue.withOpacity(0.3),
        blurRadius: 10,
        offset: const Offset(0, 4),
      ),
    ],
    gradient: const LinearGradient(
      colors: [Colors.blue, Colors.purple],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  ),
  child: const Text('Con estilo', style: TextStyle(color: Colors.white)),
)
```

## Colores

Flutter tiene colores predefinidos y sus variantes:

```dart
Colors.blue           // Azul
Colors.blue.shade200  // Azul claro
Colors.blue.shade800  // Azul oscuro

Colors.red
Colors.green
Colors.amber
Colors.grey
Colors.white
Colors.black

// Color personalizado (hex)
const Color(0xFF6200EE)   // morado Material
const Color(0xFFE91E63)   // rosa
```

## ThemeData: el tema global

En vez de estilizar cada widget individualmente, puedes definir un tema global en `MaterialApp`. Todos los widgets lo heredan automáticamente:

```dart
MaterialApp(
  title: 'Mi App',
  theme: ThemeData(
    // Color primario de la app
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.deepPurple,
      brightness: Brightness.light,
    ),
    // Fuente global
    fontFamily: 'Nunito',
    // Estilo de AppBar
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.deepPurple,
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    // Estilo de ElevatedButton
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      ),
    ),
    // Estilo de Card
    cardTheme: CardThemeData(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  ),
  home: const MiPantallaInicio(),
)
```

### Fuentes personalizadas

1. Descarga la fuente (ej. de [Google Fonts](https://fonts.google.com)) y colócala en `assets/fonts/`
2. Declárala en `pubspec.yaml`:

```yaml
flutter:
  fonts:
    - family: Nunito
      fonts:
        - asset: assets/fonts/Nunito-Regular.ttf
        - asset: assets/fonts/Nunito-Bold.ttf
          weight: 700
```

O usa el paquete `google_fonts` para cargarlas directamente:

```yaml
# pubspec.yaml
dependencies:
  google_fonts: ^6.0.0
```

```dart
import 'package:google_fonts/google_fonts.dart';

Text(
  'Hola con Google Fonts',
  style: GoogleFonts.nunito(fontSize: 20, fontWeight: FontWeight.bold),
)

// O en el tema global:
theme: ThemeData(
  textTheme: GoogleFonts.nunitoTextTheme(),
),
```

## Modo oscuro

Flutter soporta modo oscuro de forma nativa:

```dart
MaterialApp(
  theme: ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
  ),
  darkTheme: ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.deepPurple,
      brightness: Brightness.dark,
    ),
  ),
  themeMode: ThemeMode.system, // Sigue la configuración del sistema
  // themeMode: ThemeMode.dark,   // Siempre oscuro
  // themeMode: ThemeMode.light,  // Siempre claro
)
```

## Acceder al tema desde un widget

```dart
@override
Widget build(BuildContext context) {
  final colorScheme = Theme.of(context).colorScheme;
  final textTheme = Theme.of(context).textTheme;

  return Text(
    'Título',
    style: textTheme.headlineMedium?.copyWith(
      color: colorScheme.primary,
    ),
  );
}
```

## Material 3

Flutter 2026 usa **Material Design 3** por defecto. Las componentes modernas incluyen:

```dart
// Tarjeta moderna
Card.filled(
  child: Padding(
    padding: const EdgeInsets.all(16),
    child: Text('Card con Material 3'),
  ),
)

// Botón con ícono
FilledButton.icon(
  onPressed: () {},
  icon: const Icon(Icons.add),
  label: const Text('Agregar'),
)

// Chip
FilterChip(
  label: const Text('Flutter'),
  selected: true,
  onSelected: (val) {},
)

// SegmentedButton (tabs de selección)
SegmentedButton<String>(
  segments: const [
    ButtonSegment(value: 'dia', label: Text('Día')),
    ButtonSegment(value: 'semana', label: Text('Semana')),
    ButtonSegment(value: 'mes', label: Text('Mes')),
  ],
  selected: const {'dia'},
  onSelectionChanged: (Set<String> sel) {},
)
```

## Ejercicio 5: Tema personalizado

Partiendo del ejercicio anterior (app con navegación):
1. Define un `ThemeData` personalizado con:
   - Un color primario de tu elección
   - Modo oscuro configurado con `ThemeMode.system`
   - Una fuente de Google Fonts
2. Estiliza las tarjetas de la lista usando el tema, sin hardcodear colores
3. Agrega un `Switch` en la pantalla de perfil que permita alternar entre modo claro y oscuro

**Reto**: Agrega imágenes de assets locales. Descarga 2-3 imágenes, agrégalas a `assets/images/` y decláralas en `pubspec.yaml`.
