import 'package:dio/dio.dart';
// Importación de Librería para hacer peticiones HTTP

import 'package:cinemapedia_220385/config/constants/environment.dart';
// Importación del archivo que contiene la API Key y configuración base.
import 'package:cinemapedia_220385/domain/datasources/movies_datasource.dart';

import 'package:cinemapedia_220385/infrastructure/mappers/movie_mapper.dart';
// Importación del archivo que convierte datos crudos de la API en objetos del dominio (Movie).
import 'package:cinemapedia_220385/infrastructure/models/moviedb/moviedb_response.dart';
// Importación del archivo que tiene el modelo que representa la respuesta JSON de la API de TMDB.
import 'package:cinemapedia_220385/domain/entities/movie.dart';
// Importación del archivo que tiene el modelo de película
import 'package:cinemapedia_220385/infrastructure/models/moviedb/movie_detail_moviedb.dart';
import 'package:cinemapedia_220385/infrastructure/mappers/movie_detail_mapper.dart';
import 'package:cinemapedia_220385/domain/entities/movie_detail.dart';
import 'package:cinemapedia_220385/infrastructure/models/moviedb/moviedb_credits.dart';
import 'package:cinemapedia_220385/infrastructure/mappers/cast_mapper.dart';
import 'package:cinemapedia_220385/domain/entities/cast.dart';

// Creación de clase llamada MoviedbDatasource que implementa el contrato de MoviesDatasource.
// Esta clase cumple la promesa de proporcionar una forma concreta de obtener los datos de las películas
class MoviedbDatasource extends MoviesDatasource {
  // Configuración del cliente HTTP Dio
  // Se crea una instancia de Dio
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.themoviedb.org/3',
      queryParameters: {
        // Uso de la Api key que se guardó en el environment
        'api_key': Environment.theMovieDbKey,
        'language': 'es-MX',
      },
    ),
  );

  // Implementación del método getNowPlaying
  // Este método cumple con el contrato definido en MoviesDatasource.
  @override
  Future<List<Movie>> getNowPlaying({int page = 1}) async {
    final response = await dio.get(
      '/movie/now_playing',
      queryParameters: {'page': page},
    );
    // Hace una petición GET a la ruta /movie/now_playing

    final movieDBResponse = MovieDbResponse.fromJson(response.data);
    // Se hace uso del modelo de datos definido en la carpetaque sabe cómo leer el formato JSON que devuelve la API.

    // Filtrado y transformación a entidades del dominio
    final List<Movie> movies = movieDBResponse.results
        .where((moviedb) => moviedb.posterPath != 'no-poster')
        .map((moviedb) => MovieMapper.movieDBToEntity(moviedb))
        .toList();
    // convierte el resultado final en una lista de objetos Movie.

    return movies;
    // El método devuelve una lista limpia de Movie, lista para ser usada por el repositorio
  }

  @override
  Future<List<Movie>> getPopular({int page = 1}) async {
    final response = await dio.get(
      '/movie/popular',
      queryParameters: {'page': page},
    );
    // Hace una petición GET a la ruta /movie/now_playing

    final movieDBResponse = MovieDbResponse.fromJson(response.data);
    // Se hace uso del modelo de datos definido en la carpetaque sabe cómo leer el formato JSON que devuelve la API.

    // Filtrado y transformación a entidades del dominio
    final List<Movie> movies = movieDBResponse.results
        .where((moviedb) => moviedb.posterPath != 'no-poster')
        .map((moviedb) => MovieMapper.movieDBToEntity(moviedb))
        .toList();
    // convierte el resultado final en una lista de objetos Movie.

    return movies;
    // El método devuelve una lista limpia de Movie, lista para ser usada por el repositorio
  }

  @override
  Future<List<Movie>> getUpcoming({int page = 1}) async {
    final response = await dio.get(
      '/movie/upcoming',
      queryParameters: {'page': page},
    );
    // Hace una petición GET a la ruta /movie/now_playing

    final movieDBResponse = MovieDbResponse.fromJson(response.data);
    // Se hace uso del modelo de datos definido en la carpetaque sabe cómo leer el formato JSON que devuelve la API.

    // Filtrado y transformación a entidades del dominio
    final List<Movie> movies = movieDBResponse.results
        .where((moviedb) => moviedb.posterPath != 'no-poster')
        .map((moviedb) => MovieMapper.movieDBToEntity(moviedb))
        .toList();
    // convierte el resultado final en una lista de objetos Movie.

    return movies;
    // El método devuelve una lista limpia de Movie, lista para ser usada por el repositorio
  }

  @override
  Future<List<Movie>> getTopRated({int page = 1}) async {
    final response = await dio.get(
      '/movie/top_rated',
      queryParameters: {'page': page},
    );
    // Hace una petición GET a la ruta /movie/now_playing

    final movieDBResponse = MovieDbResponse.fromJson(response.data);
    // Se hace uso del modelo de datos definido en la carpetaque sabe cómo leer el formato JSON que devuelve la API.

    // Filtrado y transformación a entidades del dominio
    final List<Movie> movies = movieDBResponse.results
        .where((moviedb) => moviedb.posterPath != 'no-poster')
        .map((moviedb) => MovieMapper.movieDBToEntity(moviedb))
        .toList();
    // convierte el resultado final en una lista de objetos Movie.

    return movies;
    // El método devuelve una lista limpia de Movie, lista para ser usada por el repositorio
  }

  @override
  Future<List<Movie>> getMexicanMovies({int page = 1}) async {
    final response = await dio.get(
      '/discover/movie',
      queryParameters: {
        'page': page,
        'region': 'MX',
        'with_original_language': 'es',
        'with_origin_country': 'MX',
        'sort_by': 'vote_average.desc',
        'vote_count.gte': 10,
        'language': 'en-US',
      },
    );
    // Hace una petición GET a la ruta /movie/now_playing

    final movieDBResponse = MovieDbResponse.fromJson(response.data);
    // Se hace uso del modelo de datos definido en la carpetaque sabe cómo leer el formato JSON que devuelve la API.

    // Filtrado y transformación a entidades del dominio
    final List<Movie> movies = movieDBResponse.results
        .where((moviedb) => moviedb.posterPath != 'no-poster')
        .map((moviedb) => MovieMapper.movieDBToEntity(moviedb))
        .toList();
    // convierte el resultado final en una lista de objetos Movie.

    return movies;
    // El método devuelve una lista limpia de Movie, lista para ser usada por el repositorio
  }

  @override
  Future<MovieDetail> getMovieDetail(int movieId) async {
    final response = await dio.get('/movie/$movieId');

    final movieDetailMovieDB = MovieDetailMovieDB.fromJson(response.data);

    return MovieDetailMapper.movieDetailDBToEntity(movieDetailMovieDB);
  }

  Future<List<Cast>> getMovieCredits(int movieId) async {
    final response = await dio.get('/movie/$movieId/credits');

    final creditsResponse = CreditsResponse.fromJson(response.data);

    final List<Cast> cast = creditsResponse.cast
        .map((castDB) => CastMapper.castDBToEntity(castDB))
        .toList();

    return cast;
  }
}
