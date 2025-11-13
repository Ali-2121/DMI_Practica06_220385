import 'package:cinemapedia_220385/domain/entities/movie.dart';
import 'package:cinemapedia_220385/domain/entities/movie_detail.dart';
import 'package:cinemapedia_220385/domain/entities/cast.dart';
// Importación  del archivo donde está definida la clase Movie, que representa el modelo de las películas que se traerán del api

/*
 Este archivo sirve para definir una clase abstracta que forma parte de la arquitectura limpia (Clean Architecture) de una app Flutter

 Que sea una clase abstracta implica que sirve como una plantilla o contrato que otras clases deberán implementar.
 Define qué métodos deben existir, pero no cómo funcionan.
 */
abstract class MoviesDatasource {
  // Indica que el método es asíncrono y devolverá una lista de películas (Movie) en el futuro
  // Nombre del método: getNowPlaying
  // Parámetro opcional con valor por defecto 1, útil para paginación
  Future<List<Movie>> getNowPlaying({int page = 1});
  Future<List<Movie>> getPopular({int page = 1});
  Future<List<Movie>> getUpcoming({int page = 1});
  Future<List<Movie>> getTopRated({int page = 1});
  Future<List<Movie>> getMexicanMovies({int page = 1});
  Future<MovieDetail> getMovieDetail(int movieId);
  Future<List<Cast>> getMovieCredits(int movieId);
}
