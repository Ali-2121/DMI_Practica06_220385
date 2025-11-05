import 'package:cinemapedia_220385/infrastructure/datasources/moviedb_datasource.dart';
// Importa la clase MoviedbDatasource, que es la fuente de datos encargada de conectarse directamente con la API
import 'package:flutter_riverpod/flutter_riverpod.dart';
// Importa la librería Riverpod, que permite definir providers
import 'package:cinemapedia_220385/infrastructure/repositories/movie_repository_impl.dart';
// Importa la clase MovieRepositoryImpl, que es la implementación concreta del repositorio de películas.

// Este repositorio es inmutable
/* El repositorio no cambia durante la ejecución del programa; siempre será la misma instancia (ya que se crea dentro de un Provider, no un StateNotifierProvider). */
final movieRepositoryProvider = Provider((ref) {
  return MovieRepositoryImpl( MoviedbDatasource() );
});

// Crea un repositorio (MovieRepositoryImpl) que use la fuente de datos (MoviedbDatasource) para obtener información desde la API


