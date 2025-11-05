import 'package:cinemapedia_220385/domain/entities/movie.dart';
// Importación del archivo que contiene la entidad Movie
import 'package:cinemapedia_220385/infrastructure/models/moviedb/movie_moviedb.dart';
// Importación del modelo que contiene el modelo que representa los datos tal como los envía el API de TMDB, con nombres y tipos según la respuesta del servidor.


// Esta clase no tiene estado, solo funciones estáticas.
class MovieMapper {
//  El método movieDBToEntity recibe un objeto del tipo MovieMovieDB (el modelo que viene del API).
// Luego crea y devuelve un objeto del tipo Movie (la entidad interna de la app).
  static Movie movieDBToEntity(MovieMovieDB moviedb) => Movie(
      adult: moviedb.adult,
      backdropPath: (moviedb.backdropPath != '') 
        ? 'https://image.tmdb.org/t/p/w500${ moviedb.backdropPath }'
        : 'https://sd.keepcalms.com/i-w600/keep-calm-poster-not-found.jpg',
      genreIds: moviedb.genreIds.map((e) => e.toString()).toList(),
      // Convierte la lista de IDs de género (que vienen como enteros) a lista de Strings para adaptarla al modelo interno.
      id: moviedb.id,
      originalLanguage: moviedb.originalLanguage,
      originalTitle: moviedb.originalTitle,
      overview: moviedb.overview,
      popularity: moviedb.popularity,
      posterPath: (moviedb.posterPath != '')
        ? 'https://image.tmdb.org/t/p/w500${ moviedb.posterPath }'
        : 'no-poster',
      releaseDate: moviedb.releaseDate,
      title: moviedb.title,
      video: moviedb.video,
      voteAverage: moviedb.voteAverage,
      voteCount: moviedb.voteCount
    );
}
