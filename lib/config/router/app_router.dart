import 'package:go_router/go_router.dart';
//Importación del paquete go_router de Flutter que simplifica la navegación y gestión de rutas en aplicaciones modernas

import 'package:cinemapedia_220385/presentation/screens/screens.dart';

// Importación de screens, que es un archivo donde están lista la HomeScreen para ser importada

// Creación del enrutador principal
// Se defiune una variable global llamada appRouter de tipo GoRouter.
// Este va a controlar todas las rutas de la app.
final appRouter = GoRouter(
  //indica que cuando se abra la app, iniciará en la ruta raíz o /
  initialLocation: '/',
  routes: [
    // Definición de una ruta
    // Cada GoRoute representa una pantalla de tu app.
    GoRoute(
      // Define el path de la URL
      path: '/',
      // Este es el nombre identificador de la ruta.
      name: HomeScreen.name,
      // Aquí se define qué widget se muestra cuando se visita esa ruta.
      builder: (context, state) => const HomeScreen(),
      routes: [
        GoRoute(
          // Define el path de la URL
          path: 'movie/:id',
          // Este es el nombre identificador de la ruta.
          name: MovieScreen.name,
          // Aquí se define qué widget se muestra cuando se visita esa ruta.
          builder: (context, state) {
            // 1. Uso correcto de 'pathParameters'
            // 2. Clave del mapa 'id' sin espacios
            final movieId = state.params['id'] ?? 'no-id';
            return MovieScreen(movieId: movieId);
          },
        ),
      ],
    ),
  ],
);
