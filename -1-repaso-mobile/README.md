# Repaso práctico de desarrollo móvil

## Intro

- App nativa vs. app híbrida vs. app multiplataforma
  - **Nativa**: Android (Kotlin/Java), iOS (Swift). Máximo rendimiento, pero hay que mantener dos proyectos separados.
  - **Híbrida**: WebView envuelto en una app (Ionic, Cordova). Fácil de hacer, pero limitada en rendimiento.
  - **Multiplataforma**: Un solo código para Android, iOS, web y escritorio (Flutter, React Native). El mejor balance entre productividad y rendimiento.
- ¿Por qué Flutter?
  - Un solo código → Android, iOS, web, Linux, macOS, Windows
  - Lenguaje Dart: tipado, moderno, fácil de aprender
  - Motor gráfico propio (Skia/Impeller): no depende de componentes nativos del sistema operativo, por lo que la UI es consistente en todas las plataformas
  - Gran comunidad y soporte de Google

## Conceptos clave de apps móviles

- **Pantalla (Screen/Page)**: equivalente a una página web. Una app tiene varias pantallas.
- **Navegación**: el mecanismo para ir de una pantalla a otra. Equivale a los links y rutas en la web.
- **Estado**: los datos que la app recuerda y que cuando cambian actualizan la UI. Ej: si el usuario inició sesión, el contenido de un carrito, etc.
- **Widget**: el bloque básico de construcción de la UI en Flutter. Todo es un widget.
- **Layout**: cómo se organizan los widgets en la pantalla (filas, columnas, grillas, etc.).
- **Gestos**: toques, deslizamientos, pellizcos. La interacción táctil equivale a los eventos del mouse en web.

## Estructura de una app móvil típica

```
MiApp
├── Pantalla de bienvenida (Splash Screen)
├── Pantalla de login
├── Pantalla principal (Home)
│   ├── Barra de navegación inferior
│   ├── Lista de contenidos
│   └── Tarjetas
├── Pantalla de detalle
└── Pantalla de perfil
```

## Ejercicio previo: maqueta en papel

Antes de escribir código, es muy útil hacer una maqueta en papel (*wireframe*) de la app que vamos a construir.

**Reto**: Dibuja en papel la app de lista de tareas que iremos construyendo a lo largo del curso. Debe tener al menos:
- Un campo de texto para ingresar una tarea
- Un botón para agregar la tarea
- Una lista de tareas
- La posibilidad de marcar una tarea como completada y de eliminarla

Esta maqueta será tu guía durante todo el curso.
