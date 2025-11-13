import 'package:cinemapedia_220385/domain/entities/movie.dart';
import 'package:cinemapedia_220385/domain/entities/movie_detail.dart';
import 'package:cinemapedia_220385/domain/entities/cast.dart';

// Este archivo define una clase abstracta llamada MoviesRepository, que pertenece a la capa de dominio (domain) que es la capa de dominio, donde se definen los modelos puros

// Sirve como contrato que indica qué operaciones se pueden realizar con las películas dentro de la aplicación, sin importar de dónde vengan los datos

//Este método no tiene implementación porque la clase es abstracta.
abstract class MoviesRepository {
  Future<List<Movie>> getNowPlaying({int page = 1});
  Future<List<Movie>> getPopular({int page = 1});
  Future<List<Movie>> getUpcoming({int page = 1});
  Future<List<Movie>> getTopRated({int page = 1});
  Future<List<Movie>> getMexicanMovies({int page = 1});
  Future<MovieDetail> getMovieDetail(int movieId);
  Future<List<Cast>> getMovieCredits(int movieId);
}
