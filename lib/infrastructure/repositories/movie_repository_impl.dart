import 'package:cinemapedia_220385/domain/datasources/movies_datasource.dart';
// Importación del archivo que define la fuente de datos, la clase abstracta que sabe cómo obtener las películas
import 'package:cinemapedia_220385/domain/entities/movie.dart';
// Importación del archivo que define la entidad de dominio Movie, es decir, el modelo limpio que representa una película
import 'package:cinemapedia_220385/domain/repositories/movies_repository.dart';
// Importación del archivo que define la interfaz del repositorio (una clase abstracta con el método getNowPlaying, que la capa de dominio usa para obtener datos sin preocuparse de dónde vienen.
import 'package:cinemapedia_220385/domain/entities/movie_detail.dart';
import 'package:cinemapedia_220385/domain/entities/cast.dart';

/*
 Se importan los contratos y modelos del dominio para poder implementarlos en esta clase.
 */

/*
  Esta clase hereda de MoviesRepository, que es una clase abstracta, que define qué métodos debe tener un repositorio de películas, pero no cómo funcionan).
 */
class MovieRepositoryImpl extends MoviesRepository {
  final MoviesDatasource datasource;
  MovieRepositoryImpl(this.datasource);
  // Se declara una propiedad final llamada datasource que es del tipo MoviesDatasource.

  // Implementación del método que fue definido en la clase abstracta MoviesRepository.
  @override
  Future<List<Movie>> getNowPlaying({int page = 1}) {
    return datasource.getNowPlaying(page: page);
    // En lugar de realizar directamente la lógica aquí, se delega el trabajo al datasource, que es quien realmente sabe cómo traer los datos
  }

  @override
  Future<List<Movie>> getPopular({int page = 1}) {
    return datasource.getPopular(page: page);
  }

  @override
  Future<List<Movie>> getUpcoming({int page = 1}) {
    return datasource.getUpcoming(page: page);
  }

  @override
  Future<List<Movie>> getTopRated({int page = 1}) {
    return datasource.getTopRated(page: page);
  }

  @override
  Future<List<Movie>> getMexicanMovies({int page = 1}) {
    return datasource.getMexicanMovies(page: page);
  }

  @override
  Future<MovieDetail> getMovieDetail(int movieId) {
    return datasource.getMovieDetail(movieId);
  }

  @override
  Future<List<Cast>> getMovieCredits(int movieId) {
    return datasource.getMovieCredits(movieId);
  }
}
