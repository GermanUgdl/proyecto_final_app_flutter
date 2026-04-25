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

### Estructura del Proyecto


### Descripción de cada carpeta

| Carpeta | Propósito |
|---------|-----------|
| `models/` | Define la estructura de datos (clase Frase) |
| `services/` | Contiene la lógica de negocio (API y almacenamiento) |
| `screens/` | Cada pantalla de la aplicación |
| `widgets/` | Widgets reutilizables (no se usaron en esta versión) |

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
### Mapa de navegación
