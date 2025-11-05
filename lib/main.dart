import 'package:flutter/material.dart';
// Importación de  la biblioteca principal de Flutter para crear interfaces gráficas 

import 'package:cinemapedia_220385/config/router/app_router.dart';
// Importación  del archivo donde se definió la configuración de rutas (appRouter).
import 'package:flutter_dotenv/flutter_dotenv.dart';
// Importación de la  librería flutter_dotenv, que sirve para leer variables de entorno desde un archivo .env

import 'package:cinemapedia_220385/config/theme/app_theme.dart';
// Importación de la clase personalizada AppTheme, donde se definió el tema visual de la app
import 'package:flutter_riverpod/flutter_riverpod.dart';
// Importa Riverpod, el gestor de estado

// Define la función principal main(), punto de entrada de la app Flutter.
// El tipo Future<void> indica que puede ejecutar código asíncrono (usando await dentro).
Future<void> main() async{

// Carga las variables de entorno desde el archivo .env antes de iniciar la app.
  await dotenv.load(fileName: '.env');

  // runApp() es la función que lanza la interfaz principal.
  runApp(
    // ProviderScope es un widget obligatorio al usar Riverpod: crea el contenedor global donde viven todos los providers.
    const ProviderScope(child: MainApp() )
  );
}

// Declara el widget principal de la aplicación (MainApp).
// Es un StatelessWidget porque no maneja estado directamente;
class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: appRouter,
      // asigna la configuración de rutas
      debugShowCheckedModeBanner: false,
      // quita la etiqueta “Debug” del extremo superior derecho.
      theme: AppTheme().getTheme(),
      // Aplica el tema visual global, definido en tu clase AppTheme.
    );
  }
}
