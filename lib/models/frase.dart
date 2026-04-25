class Frase {
  final String texto;
  final String autor;

  Frase({
    required this.texto,
    required this.autor,
  });

  // Convertir Frase a Map (para guardar en Hive)
  Map<String, dynamic> toMap() {
    return {
      'texto': texto,
      'autor': autor,
    };
  }

  // Convertir Map a Frase (para leer de Hive)
  factory Frase.fromMap(Map<String, dynamic> map) {
    return Frase(
      texto: map['texto'] ?? '',
      autor: map['autor'] ?? 'Anónimo',
    );
  }
}