import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/frase.dart';

class StorageService {
  // Nombre de la caja de Hive donde guardaremos frases
  static const String frasesBoxName = 'frases_favoritas';
  
  // Clave para SharedPreferences
  static const String nombreUsuarioKey = 'nombre_usuario';

  // Inicializar Hive (llamar en main.dart)
  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(frasesBoxName);
  }

  // ========== Hive: Guardar frase favorita ==========
  static Future<void> guardarFrase(Frase frase) async {
    final box = Hive.box(frasesBoxName);
    await box.add(frase.toMap());
  }

  // ========== Hive: Obtener todas las frases favoritas ==========
  static List<Frase> obtenerFrasesFavoritas() {
    final box = Hive.box(frasesBoxName);
    final List<Frase> frases = [];

    for (var i = 0; i < box.length; i++) {
      final map = box.getAt(i);
      if (map != null) {
        frases.add(Frase.fromMap(map));
      }
    }
    return frases;
  }

  // ========== Hive: Eliminar frase por índice ==========
  static Future<void> eliminarFrase(int index) async {
    final box = Hive.box(frasesBoxName);
    await box.deleteAt(index);
  }

  // ========== Hive: Obtener cantidad de frases ==========
  static int obtenerCantidadFrases() {
    final box = Hive.box(frasesBoxName);
    return box.length;
  }

  // ========== SharedPreferences: Guardar nombre ==========
  static Future<void> guardarNombreUsuario(String nombre) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(nombreUsuarioKey, nombre);
  }

  // ========== SharedPreferences: Obtener nombre ==========
  static Future<String?> obtenerNombreUsuario() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(nombreUsuarioKey);
  }
}