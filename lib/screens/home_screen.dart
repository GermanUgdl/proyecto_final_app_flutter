import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';
import '../models/frase.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService _apiService = ApiService();
  
  // Variables para manejar el estado
  Frase? _fraseActual;
  bool _cargando = false;
  String? _errorMensaje;
  bool _animar = false;

  // Método para obtener una frase de la API
  Future<void> _obtenerFrase() async {
    setState(() {
      _cargando = true;
      _errorMensaje = null;
      _fraseActual = null;
    });

    try {
      final frase = await _apiService.obtenerFraseAleatoria();
      setState(() {
        _fraseActual = frase;
        _cargando = false;
        _animar = true;
      });
      
      // Resetear animación después de 500ms
      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted) {
          setState(() {
            _animar = false;
          });
        }
      });
    } catch (e) {
      setState(() {
        _errorMensaje = e.toString();
        _cargando = false;
      });
    }
  }

  // Método para guardar frase favorita
  Future<void> _guardarFavorito() async {
    if (_fraseActual != null) {
      await StorageService.guardarFrase(_fraseActual!);
      
      // Mostrar mensaje de confirmación
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('✅ Frase guardada en favoritos'),
            duration: Duration(seconds: 1),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Frases del Día'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.pushNamed(context, '/favoritos');
            },
            tooltip: 'Ver favoritos',
          ),
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.pushNamed(context, '/perfil');
            },
            tooltip: 'Mi perfil',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Botón para obtener frase
            ElevatedButton.icon(
              onPressed: _cargando ? null : _obtenerFrase,
              icon: const Icon(Icons.auto_awesome),
              label: const Text('Obtener Frase del Día'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Contenedor animado para mostrar la frase
            Expanded(
              child: Center(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: _animar ? 400 : 350,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.deepPurple.shade50,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: _animar
                        ? [
                            BoxShadow(
                              color: Colors.deepPurple.withValues(alpha: 0.3),
                              blurRadius: 20,
                              spreadRadius: 5,
                            ),
                          ]
                        : null,
                  ),
                  child: _buildContenido(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContenido() {
    // Estado de carga
    if (_cargando) {
      return const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text('Buscando frase inspiradora...'),
        ],
      );
    }
    
    // Estado de error
    if (_errorMensaje != null) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, color: Colors.red, size: 48),
          const SizedBox(height: 16),
          Text(
            'Error: $_errorMensaje',
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.red),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _obtenerFrase,
            child: const Text('Reintentar'),
          ),
        ],
      );
    }
    
    // Estado sin frase (esperando acción)
    if (_fraseActual == null) {
      return const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.lightbulb_outline, size: 64, color: Colors.grey),
          SizedBox(height: 16),
          Text(
            'Presiona el botón\npara obtener una frase',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
      );
    }
    
    // Estado con frase cargada
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(Icons.format_quote, size: 40, color: Colors.deepPurple),
        const SizedBox(height: 16),
        Text(
          '"${_fraseActual!.texto}"',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 20, fontStyle: FontStyle.italic),
        ),
        const SizedBox(height: 16),
        Text(
          '— ${_fraseActual!.autor}',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.deepPurple.shade700,
          ),
        ),
        const SizedBox(height: 24),
        // Botón para guardar favorito
        ElevatedButton.icon(
          onPressed: _guardarFavorito,
          icon: const Icon(Icons.favorite_border),
          label: const Text('Guardar en favoritos'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.pink.shade100,
            foregroundColor: Colors.pink.shade900,
          ),
        ),
      ],
    );
  }
}