# Dart Moderno

Flutter usa el lenguaje **Dart**. Es un lenguaje tipado, orientado a objetos y con soporte para programación asíncrona. Si ya conoces JavaScript, Python o Java, aprenderás Dart rápidamente. Aquí veremos las características más relevantes para Flutter.

## Variables y tipos

Dart es de tipado estático, pero puede inferir el tipo:

```dart
// Tipado explícito
String nombre = 'Ana';
int edad = 25;
double altura = 1.65;
bool esEstudiante = true;

// Inferencia de tipo con var
var ciudad = 'La Paz'; // Dart infiere que es String
var puntos = 100;      // Dart infiere que es int
```

Para variables que pueden ser nulas se usa `?`:

```dart
String? apodo; // puede ser null
apodo = 'La negra';
apodo = null; // válido
```

Para constantes se usa `const` o `final`:

```dart
const PI = 3.14159;       // constante en tiempo de compilación
final fecha = DateTime.now(); // constante en tiempo de ejecución (se asigna una vez)
```

## Funciones

Tres formas de definir funciones:

```dart
// Función normal
int suma(int a, int b) {
  return a + b;
}

// Función flecha (una sola expresión)
int sumaFlecha(int a, int b) => a + b;

// Función anónima (similar a las arrow functions de JS)
var multiplicar = (int a, int b) => a * b;
```

### Parámetros nombrados

Muy comunes en Flutter. Se definen con `{}` y son opcionales por defecto:

```dart
void saludar({String nombre = 'Visitante', int veces = 1}) {
  for (int i = 0; i < veces; i++) {
    print('Hola, $nombre!');
  }
}

// Se llaman especificando el nombre
saludar(nombre: 'Pedro', veces: 3);
saludar(nombre: 'Ana');
saludar();
```

Para hacerlos requeridos se usa `required`:

```dart
void mostrarPerfil({required String nombre, required int edad}) {
  print('$nombre tiene $edad años');
}

mostrarPerfil(nombre: 'Luis', edad: 30);
```

## Clases y objetos

Dart es orientado a objetos. Los widgets de Flutter son clases:

```dart
class Persona {
  String nombre;
  int edad;

  // Constructor
  Persona({required this.nombre, required this.edad});

  // Método
  void presentarse() {
    print('Hola, soy $nombre y tengo $edad años.');
  }
}

// Crear un objeto
var persona = Persona(nombre: 'Carmen', edad: 28);
persona.presentarse(); // Hola, soy Carmen y tengo 28 años.
```

### Herencia

```dart
class Estudiante extends Persona {
  String carrera;

  Estudiante({required super.nombre, required super.edad, required this.carrera});

  @override
  void presentarse() {
    super.presentarse();
    print('Estudio $carrera.');
  }
}
```

## Listas (equivalente a los Arrays de JS)

```dart
// Lista de enteros
List<int> numeros = [1, 2, 3, 4, 5];

// Lista de strings inferida
var frutas = ['manzana', 'pera', 'uva'];

// Operaciones comunes
frutas.add('naranja');
frutas.remove('pera');
print(frutas.length); // 3
print(frutas[0]);     // manzana
```

### Iteración: map, where y forEach

```dart
var numeros = [1, 2, 3, 4, 5, 6];

// map (transforma cada elemento)
var cuadrados = numeros.map((n) => n * n).toList();
// [1, 4, 9, 16, 25, 36]

// where (filtra, equivale a filter en JS)
var pares = numeros.where((n) => n % 2 == 0).toList();
// [2, 4, 6]

// forEach (itera sin devolver nada)
numeros.forEach((n) => print(n));
```

## Mapas (equivalente a los objetos de JS)

```dart
Map<String, dynamic> persona = {
  'nombre': 'Rosa',
  'edad': 22,
  'activa': true,
};

print(persona['nombre']); // Rosa
persona['ciudad'] = 'Cochabamba'; // agregar clave
```

## Operador spread

Igual que en JS, se usa `...` para expandir listas:

```dart
var lista1 = [1, 2, 3];
var lista2 = [4, 5, 6];
var combinada = [...lista1, ...lista2];
// [1, 2, 3, 4, 5, 6]
```

## Interpolación de strings

Con `$variable` o `${expresion}`:

```dart
String nombre = 'Juana';
int edad = 25;

print('Hola, $nombre. Tienes $edad años.');
print('El doble de tu edad es ${edad * 2}.');
```

## Operador ternario

```dart
// condicion ? siVerdadero : siFalso
bool esMayor = edad >= 18 ? true : false;
String mensaje = esMayor ? 'Adulto' : 'Menor de edad';
```

## Null safety y operador ??

Dart tiene *null safety* integrado. El operador `??` devuelve un valor por defecto si algo es null:

```dart
String? apodo;
String nombre = apodo ?? 'Sin apodo'; // 'Sin apodo'
```

El operador `?.` permite acceder a propiedades de forma segura:

```dart
String? texto;
int? longitud = texto?.length; // null, en vez de error
```

## Async / Await

Para operaciones asíncronas como llamadas a APIs:

```dart
Future<String> obtenerDatos() async {
  // simula espera de red
  await Future.delayed(Duration(seconds: 2));
  return 'Datos recibidos';
}

void main() async {
  print('Iniciando...');
  String resultado = await obtenerDatos();
  print(resultado); // se ejecuta después de 2 segundos
}
```

## Ejercicio

En DartPad ([dartpad.dev](https://dartpad.dev)) escribe un programa que:
1. Tenga una lista de al menos 5 productos con nombre y precio
2. Filtre los productos con precio mayor a 50
3. Imprima el nombre de cada producto filtrado con su precio usando interpolación de strings
