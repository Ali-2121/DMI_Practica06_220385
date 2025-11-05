import 'package:flutter/material.dart';
// Importación  del paquete principal de Flutter, que contiene todos los widgets y clases necesarias para crear interfaces gráficas,


// Se define una clase que servirá para centralizar la configuración del tema visual de toda la app.
class AppTheme {

/* Este método devuelve un objeto de tipo ThemeData, que Flutter usa para aplicar el tema global de la aplicación. */
  ThemeData getTheme() => ThemeData(
    // Activa Material Design 3, la versión más reciente del sistema de diseño de Google.
    useMaterial3: true,
    /* sirve como semilla para generar automáticamente una paleta de colores coherente (primario, secundario, fondo, etc.) que Flutter aplicará en toda la app.*/
    colorSchemeSeed: const Color(0xFF2862F5)
  );


}