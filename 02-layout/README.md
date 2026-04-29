# Layout

El layout es la forma en que organizamos los widgets en la pantalla. En Flutter, los widgets de layout más importantes son `Column`, `Row`, `Stack`, `ListView` y `GridView`. Se comportan como el `flexbox` y `grid` de CSS.

## Column

Organiza sus hijos verticalmente (en columna). Equivalente a un `div` con `flex-direction: column`.

```dart
Column(
  mainAxisAlignment: MainAxisAlignment.center,   // eje vertical
  crossAxisAlignment: CrossAxisAlignment.start,  // eje horizontal
  children: [
    Text('Primero'),
    Text('Segundo'),
    Text('Tercero'),
  ],
)
```

Los valores de `MainAxisAlignment`:
- `start`: alinea al inicio (por defecto)
- `center`: centra
- `end`: alinea al final
- `spaceBetween`: espacio entre elementos
- `spaceAround`: espacio alrededor
- `spaceEvenly`: espacio uniforme

## Row

Organiza sus hijos horizontalmente (en fila). Mismas propiedades que `Column` pero en el eje opuesto.

```dart
Row(
  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  children: [
    Icon(Icons.home),
    Icon(Icons.search),
    Icon(Icons.person),
  ],
)
```

## Padding y SizedBox

`Padding` agrega espaciado interno alrededor de un widget (equivalente a `padding` en CSS):

```dart
Padding(
  padding: const EdgeInsets.all(16),      // todos los lados
  // padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
  // padding: const EdgeInsets.only(left: 16, top: 8),
  child: Text('Con padding'),
)
```

`SizedBox` define un espacio fijo (equivalente a `margin` entre elementos):

```dart
Column(
  children: [
    Text('Arriba'),
    const SizedBox(height: 16), // espacio de 16px
    Text('Abajo'),
  ],
)
```

## Expanded y Flexible

`Expanded` hace que un widget ocupe todo el espacio disponible en su eje. Equivale a `flex: 1` en CSS:

```dart
Row(
  children: [
    Expanded(child: Text('Este texto toma todo el espacio disponible')),
    Icon(Icons.arrow_forward),
  ],
)
```

Varios `Expanded` comparten el espacio proporcionalmente con `flex`:

```dart
Row(
  children: [
    Expanded(flex: 2, child: Container(color: Colors.blue)),  // 2/3 del ancho
    Expanded(flex: 1, child: Container(color: Colors.red)),   // 1/3 del ancho
  ],
)
```

## Container

Es el widget más versátil. Puede tener tamaño, color, borde, sombra, padding, margin, etc. Es como un `div` con estilos en CSS:

```dart
Container(
  width: 200,
  height: 100,
  margin: const EdgeInsets.all(8),
  padding: const EdgeInsets.all(16),
  decoration: BoxDecoration(
    color: Colors.blue.shade100,
    borderRadius: BorderRadius.circular(12),
    boxShadow: [
      BoxShadow(
        color: Colors.grey.withOpacity(0.5),
        blurRadius: 8,
        offset: const Offset(0, 4),
      ),
    ],
  ),
  child: Text('Soy un Container'),
)
```

## Stack

Apila widgets uno encima del otro. Equivale a `position: absolute` en CSS. Útil para superposiciones:

```dart
Stack(
  children: [
    Image.network('https://picsum.photos/300/200'),
    Positioned(
      bottom: 8,
      left: 8,
      child: Text(
        'Pie de foto',
        style: TextStyle(color: Colors.white, fontSize: 16),
      ),
    ),
  ],
)
```

## ListView

Muestra una lista de elementos con scroll. Esencial para mostrar colecciones:

```dart
// Lista de elementos fijos
ListView(
  children: [
    ListTile(
      leading: Icon(Icons.person),
      title: Text('Ana García'),
      subtitle: Text('Desarrolladora'),
      trailing: Icon(Icons.arrow_forward_ios),
    ),
    ListTile(
      leading: Icon(Icons.person),
      title: Text('Pedro López'),
      subtitle: Text('Diseñador'),
    ),
  ],
)
```

Para listas largas generadas dinámicamente, usa `ListView.builder`:

```dart
final personas = ['Ana', 'Pedro', 'María', 'Carlos', 'Rosa'];

ListView.builder(
  itemCount: personas.length,
  itemBuilder: (context, index) {
    return ListTile(
      leading: CircleAvatar(child: Text(personas[index][0])),
      title: Text(personas[index]),
    );
  },
)
```

## GridView

Muestra elementos en una cuadrícula:

```dart
GridView.builder(
  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,      // 2 columnas
    crossAxisSpacing: 8,
    mainAxisSpacing: 8,
  ),
  itemCount: 10,
  itemBuilder: (context, index) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.primaries[index % Colors.primaries.length],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(child: Text('Item $index', style: const TextStyle(color: Colors.white))),
    );
  },
)
```

## Ejercicio 2: Maqueta con componentes

Crea un nuevo proyecto o modifica el anterior. Construye una pantalla de inicio de una app con:
- Un `AppBar` con el título de tu app
- Un encabezado de bienvenida con nombre y foto (usando `Row` o `Stack`)
- Una sección con tarjetas en `GridView` (ej: categorías de productos, cursos, noticias)
- Una sección de lista con `ListView.builder` (ej: lista de elementos recientes)

Usa `Column` como widget raíz del `body` y envuélvelo en un `SingleChildScrollView` para que sea desplazable:

```dart
body: SingleChildScrollView(
  child: Column(
    children: [
      // tus widgets aquí
    ],
  ),
),
```
