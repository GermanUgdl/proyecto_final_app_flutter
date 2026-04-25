# 📱 Mi Colección de Frases

Aplicación móvil desarrollada en **Flutter** que permite obtener frases inspiradoras desde una API externa, guardar frases favoritas en una base de datos local, y personalizar el perfil de usuario.

---

## 📋 Tabla de Contenidos

- [Resumen del Proyecto](#resumen-del-proyecto)
- [Requisitos Técnicos Cubiertos](#requisitos-técnicos-cubiertos)
- [Arquitectura de la Aplicación](#arquitectura-de-la-aplicación)
- [Estructura del Proyecto](#estructura-del-proyecto)
- [Flujo de Navegación](#flujo-de-navegación)
- [Widgets Clave Utilizados](#widgets-clave-utilizados)
- [Consumo de API](#consumo-de-api)
- [Persistencia de Datos](#persistencia-de-datos)
- [Animaciones](#animaciones)
- [Capturas de Pantalla](#capturas-de-pantalla)
- [Tecnologías Utilizadas](#tecnologías-utilizadas)
- [Instalación y Ejecución](#instalación-y-ejecución)
- [Próximas Mejoras](#próximas-mejoras)

---

## 🎯 Resumen del Proyecto

### Descripción breve
**"Mi Colección de Frases"** es una aplicación móvil que permite a los usuarios obtener frases aleatorias desde una API pública (con respaldo local en caso de fallo de conexión), guardar sus frases favoritas en una base de datos local Hive, visualizarlas en una cuadrícula, eliminarlas cuando deseen, y personalizar su nombre de usuario mediante SharedPreferences.

### Público objetivo
Personas que buscan motivación diaria, estudiantes, profesionales, escritores, y cualquier usuario interesado en guardar y organizar frases inspiradoras.

### Principales funcionalidades
| Funcionalidad | Descripción |
|---------------|-------------|
| 🎲 **Obtener frases** | Consumo de API externa con manejo de errores y fallback local |
| 💾 **Guardar favoritos** | Almacenamiento local con Hive (base de datos NoSQL) |
| 📱 **Ver favoritos** | Visualización en GridView con tarjetas personalizadas |
| 🗑️ **Eliminar frases** | Botón de eliminar con diálogo de confirmación (Stack + AlertDialog) |
| 👤 **Perfil de usuario** | Guardar nombre de usuario con SharedPreferences |
| ✨ **Animaciones** | AnimatedContainer al obtener nuevas frases |

---

## ✅ Requisitos Técnicos Cubiertos

| Requisito | Estado | Implementación |
|-----------|--------|----------------|
| Fundamentos de Dart | ✅ | Variables, tipos, condicionales, bucles, funciones, colecciones |
| Widgets básicos | ✅ | Text, Container, Row, Column, Image, Icon |
| StatefulWidget + setState | ✅ | HomeScreen y FavoritosScreen |
| Navegación (push/pop + rutas nombradas) | ✅ | 3 pantallas con rutas en main.dart |
| ListView/GridView/Stack | ✅ | GridView + Stack en favoritos |
| Formulario con validación | ✅ | PerfilScreen con TextFormField y validator |
| Consumo de API | ✅ | api_service.dart con http y manejo de errores |
| Hive (persistencia local) | ✅ | guardarFrase, obtenerFrasesFavoritas, eliminarFrase |
| SharedPreferences | ✅ | guardarNombreUsuario, obtenerNombreUsuario |
| Animaciones | ✅ | AnimatedContainer en HomeScreen |

---

## 🏗️ Arquitectura de la Aplicación

### Patrón utilizado
La aplicación sigue una **arquitectura por capas** (separación de responsabilidades):

- **Capa de presentación**: Screens (UI)
- **Capa de lógica de negocio**: Services
- **Capa de datos**: Models

### Descripción de cada carpeta

| Carpeta | Propósito |
|---------|-----------|
| `models/` | Define la estructura de datos (clase Frase) |
| `services/` | Contiene la lógica de negocio (API y almacenamiento) |
| `screens/` | Cada pantalla de la aplicación |
| `widgets/` | Widgets reutilizables |

---

## 🧭 Flujo de Navegación

### Rutas definidas en `main.dart`

| Ruta | Pantalla | Descripción |
|------|----------|-------------|
| `/` | HomeScreen | Pantalla principal (obtener frases) |
| `/favoritos` | FavoritosScreen | Lista de frases guardadas en GridView |
| `/perfil` | PerfilScreen | Configuración de usuario (nombre) |

### Código de navegación

```dart
// main.dart - Rutas nombradas
routes: {
  '/': (context) => const HomeScreen(),
  '/favoritos': (context) => const FavoritosScreen(),
  '/perfil': (context) => const PerfilScreen(),
}

// Navegar a favoritos
Navigator.pushNamed(context, '/favoritos');

// Navegar a perfil
Navigator.pushNamed(context, '/perfil');

// Regresar a pantalla anterior
Navigator.pop(context);
```

---

## 🎨 Widgets Clave Utilizados

### StatefulWidget
- **HomeScreen**: Maneja obtención de frases, carga, animaciones y estado
- **FavoritosScreen**: Gestiona la lista de favoritos con actualización dinámica
- **PerfilScreen**: Formulario para actualizar datos del usuario

### Material Widgets
| Widget | Uso |
|--------|-----|
| `Scaffold` | Estructura básica de cada pantalla |
| `AppBar` | Barra de aplicación superior |
| `FloatingActionButton` | Botón para obtener nuevas frases |
| `GridView.builder` | Visualización de frases favoritas |
| `Stack` | Superposición de elementos en tarjetas |
| `AnimatedContainer` | Animación suave al cargar frases |
| `TextFormField` | Campo de entrada en perfil |
| `AlertDialog` | Confirmación antes de eliminar |
| `SnackBar` | Notificaciones de acciones |
| `CircularProgressIndicator` | Indicador de carga |

---

## 🌐 Consumo de API

### Endpoint utilizado
```
https://official-joke-api.appspot.com/random_joke
```

### Implementación en `api_service.dart`

```dart
Future<Frase> obtenerFraseAleatoria() async {
  try {
    final response = await http.get(Uri.parse(apiUrl));
    
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return Frase(
        texto: '${data['setup']} - ${data['punchline']}',
        autor: 'Chiste del día',
      );
    } else {
      throw Exception('Error HTTP: ${response.statusCode}');
    }
  } catch (e) {
    // Frase local por si falla la conexión
    return Frase(
      texto: 'La perseverancia no es una carrera larga; son muchas carreras cortas una tras otra',
      autor: 'Walter Elliot',
    );
  }
}
```

### Manejo de errores
✅ Fallback local si no hay conexión
✅ Validación de status code HTTP
✅ Try-catch para excepciones de red

---

## 💾 Persistencia de Datos

### Hive (Base de datos NoSQL)
```dart
// Guardar frase
static Future<void> guardarFrase(Frase frase) async {
  final box = Hive.box(frasesBoxName);
  await box.add(frase.toMap());
}

// Obtener todas las frases
static List<Frase> obtenerFrasesFavoritas() {
  final box = Hive.box(frasesBoxName);
  // Conversión de Map a Frase
}

// Eliminar frase por índice
static Future<void> eliminarFrase(int index) async {
  final box = Hive.box(frasesBoxName);
  await box.deleteAt(index);
}
```

### SharedPreferences (Datos simples)
```dart
// Guardar nombre de usuario
static Future<void> guardarNombreUsuario(String nombre) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString(nombreUsuarioKey, nombre);
}

// Obtener nombre de usuario
static Future<String?> obtenerNombreUsuario() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString(nombreUsuarioKey);
}
```

### Ventajas
- **Hive**: Rápido, eficiente, ideal para objetos complejos
- **SharedPreferences**: Simple, perfecto para valores primitivos

---

## ✨ Animaciones

### AnimatedContainer en HomeScreen
```dart
AnimatedContainer(
  duration: const Duration(milliseconds: 500),
  height: _animar ? 250 : 200,
  width: double.infinity,
  // Los cambios en dimensiones se animan automáticamente
)
```

### Efecto
- Al cargar una nueva frase, el contenedor cambia de tamaño
- Transición suave de 500ms
- Mejora la experiencia visual del usuario

---

## 📱 Descripción de Pantallas

### 🏠 HomeScreen
**Funcionalidad principal**: Obtener y visualizar frases aleatorias

**Características**:
- Botón flotante para obtener nuevas frases
- Indicador de carga mientras se consulta la API
- Frase actual mostrada con autor
- Botón "Guardar en favoritos"
- Animación suave al cambiar de frase
- Manejo de errores con mensajes

**Widgets clave**: FloatingActionButton, AnimatedContainer, CircularProgressIndicator

---

### ❤️ FavoritosScreen
**Funcionalidad principal**: Ver y gestionar frases guardadas

**Características**:
- GridView para visualizar todas las frases favoritas
- Tarjetas (FraseCard) con información de cada frase
- Botón eliminar con confirmación (AlertDialog)
- Mensaje si no hay frases guardadas
- Actualización dinámica al eliminar

**Widgets clave**: GridView.builder, Stack, AlertDialog

---

### 👤 PerfilScreen
**Funcionalidad principal**: Personalización del perfil de usuario

**Características**:
- Formulario para ingresar nombre de usuario
- Validación de entrada (no vacío)
- Guardado automático en SharedPreferences
- Recuperación de nombre al abrir la pantalla
- Mensaje de confirmación al guardar

**Widgets clave**: TextFormField, Form, FormState

---

## 🎯 Modelo de Datos

### Clase Frase
```dart
class Frase {
  final String texto;
  final String autor;

  Frase({
    required this.texto,
    required this.autor,
  });

  Map<String, dynamic> toMap() {
    return {
      'texto': texto,
      'autor': autor,
    };
  }

  factory Frase.fromMap(Map<String, dynamic> map) {
    return Frase(
      texto: map['texto'] ?? '',
      autor: map['autor'] ?? 'Anónimo',
    );
  }
}
```

---

## 📦 Dependencias Utilizadas

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8          # Iconos iOS
  http: ^1.1.0                     # Consumo de API
  hive: ^2.2.3                     # Base de datos local
  hive_flutter: ^1.1.0             # Hive para Flutter
  shared_preferences: ^2.2.2       # Almacenamiento simple
```

---

## 🚀 Instalación y Ejecución

### Requisitos previos
- Flutter SDK instalado (versión 3.0+)
- Dart SDK
- Un emulador o dispositivo físico conectado

### Pasos de instalación

1. **Clonar el repositorio**
```bash
git clone https://github.com/GermanUgdl/proyecto_final_app_flutter.git
cd proyecto_final
```

2. **Obtener las dependencias**
```bash
flutter pub get
```

3. **Ejecutar la aplicación**
```bash
flutter run
```

4. **Generar APK (Android)**
```bash
flutter build apk --release
```

5. **Generar IPA (iOS)**
```bash
flutter build ios --release
```

---

## 📸 Estructura de Directorios

```
proyecto_final/
├── lib/
│   ├── main.dart                    # Punto de entrada
│   ├── models/
│   │   └── frase.dart              # Modelo de datos
│   ├── services/
│   │   ├── api_service.dart        # Consumo de API
│   │   └── storage_service.dart    # Almacenamiento local
│   ├── screens/
│   │   ├── home_screen.dart        # Pantalla principal
│   │   ├── favoritos_screen.dart   # Lista de favoritos
│   │   └── perfil_screen.dart      # Perfil de usuario
│   └── widgets/
│       └── frase_card.dart         # Widget reutilizable
├── pubspec.yaml                     # Configuración del proyecto
└── README.md                        # Este archivo
```

---

## 🔍 Flujo de la Aplicación

### 1. Inicio
- `main()` inicializa Hive
- Se carga `MyApp` con rutas nombradas
- Se muestra `HomeScreen` por defecto

### 2. Obtener Frase
- Usuario toca botón flotante
- Se llama a `ApiService.obtenerFraseAleatoria()`
- Si hay conexión: trae frase de API
- Si no hay conexión: usa frase local
- Se actualiza UI con `setState()`
- Se dispara animación `AnimatedContainer`

### 3. Guardar Favorito
- Usuario toca "Guardar en favoritos"
- Se llama a `StorageService.guardarFrase()`
- Se guarda en Hive
- Se muestra SnackBar de confirmación

### 4. Ver Favoritos
- Usuario navega a `/favoritos`
- Se recuperan frases de Hive
- Se muestran en GridView
- Se permite eliminar con confirmación

### 5. Actualizar Perfil
- Usuario navega a `/perfil`
- Ingresa nombre de usuario
- Se guarda en SharedPreferences
- Datos persisten entre sesiones

---

## ✅ Checklist de Requisitos

- ✅ Fundamentos de Dart: variables, tipos, condicionales, bucles, funciones
- ✅ Widgets básicos: Text, Container, Row, Column, Icon, etc.
- ✅ StatefulWidget y setState para manejo de estado
- ✅ Navegación con push/pop y rutas nombradas
- ✅ ListView/GridView (GridView en favoritos)
- ✅ Stack para superposición de elementos
- ✅ Formularios con validación (PerfilScreen)
- ✅ Consumo de API HTTP con manejo de errores
- ✅ Hive para persistencia local (NoSQL)
- ✅ SharedPreferences para datos simples
- ✅ Animaciones (AnimatedContainer)
- ✅ Material Design 3
- ✅ Iconografía y estilos visuales

---

## 🎓 Conceptos Aprendidos

1. **Arquitectura en capas**: Separación de responsabilidades
2. **Async/Await**: Manejo de operaciones asíncronas
3. **State Management**: Con setState (arquitectura simple)
4. **RESTful API**: Consumo de servicios web
5. **Persistencia de datos**: Hive y SharedPreferences
6. **Validación de formularios**: TextFormField y Form
7. **Animaciones**: AnimatedContainer
8. **Material Design 3**: Tema moderno y responsivo

---

## 🚀 Próximas Mejoras

- [ ] Implementar Provider para state management avanzado
- [ ] Agregar búsqueda y filtrado de frases
- [ ] Exportar favoritos a PDF
- [ ] Tema claro/oscuro (dark mode)
- [ ] Compartir frases en redes sociales
- [ ] Categorías de frases
- [ ] Historial de frases vistas
- [ ] Sincronización con cloud (Firebase)
- [ ] Pruebas unitarias y de integración
- [ ] Soporte multiidioma (i18n)

---

## 👨‍💻 Autor

**Desarrollado por**: Germán Ugdl  
**Fecha**: Abril 2026  
**Institución**: CUATRIMESTRE 8 - DESARROLLO APLICACIONES MÓVILES  

---

## 📄 Licencia

Este proyecto es educativo y está disponible bajo la licencia MIT.

---

## 📧 Contacto

Para preguntas o sugerencias, contacta al desarrollador.

---

## 🙏 Agradecimientos

- API utilizada: [Official Joke API](https://official-joke-api.appspot.com/)
- Framework: [Flutter](https://flutter.dev/)
- Paquetes: [Hive](https://docs.hivedb.dev/), [SharedPreferences](https://pub.dev/packages/shared_preferences)
