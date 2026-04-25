import 'package:flutter/material.dart';
import 'services/storage_service.dart';
import 'screens/home_screen.dart';
import 'screens/favoritos_screen.dart';
import 'screens/perfil_screen.dart';

void main() async {
  // Asegurar que los servicios asíncronos se inicialicen
  WidgetsFlutterBinding.ensureInitialized();
  
  // Inicializar Hive
  await StorageService.init();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mi Colección de Frases',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/favoritos': (context) => const FavoritosScreen(),
        '/perfil': (context) => const PerfilScreen(),
      },
    );
  }
}