import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/frase.dart';

class ApiService {
  static const String apiUrl = 'https://official-joke-api.appspot.com/random_joke';
  
  // También puedes usar: https://icanhazdadjoke.com/ (requiere headers)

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
      // Frase local por si falla
      return Frase(
        texto: 'La perseverancia no es una carrera larga; son muchas carreras cortas una tras otra',
        autor: 'Walter Elliot',
      );
    }
  }
}