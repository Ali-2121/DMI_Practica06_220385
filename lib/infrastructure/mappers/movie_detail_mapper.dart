import 'package:cinemapedia_220385/domain/entities/movie_detail.dart';
import 'package:cinemapedia_220385/infrastructure/models/moviedb/movie_detail_moviedb.dart';

class MovieDetailMapper {
  static MovieDetail movieDetailDBToEntity(MovieDetailMovieDB moviedb) =>
      MovieDetail(
        adult: moviedb.adult,
        backdropPath: (moviedb.backdropPath != '')
            ? 'https://image.tmdb.org/t/p/w500${moviedb.backdropPath}'
            : 'https://sd.keepcalms.com/i-w600/keep-calm-poster-not-found.jpg',
        genres: moviedb.genres
            .map((genre) => GenreEntity(id: genre.id, name: genre.name))
            .toList(),
        id: moviedb.id,
        originalLanguage: moviedb.originalLanguage,
        originalTitle: moviedb.originalTitle,
        overview: moviedb.overview,
        popularity: moviedb.popularity,
        posterPath: (moviedb.posterPath != '')
            ? 'https://image.tmdb.org/t/p/w500${moviedb.posterPath}'
            : 'https://sd.keepcalms.com/i-w600/keep-calm-poster-not-found.jpg',
        releaseDate: moviedb.releaseDate,
        runtime: moviedb.runtime,
        title: moviedb.title,
        voteAverage: moviedb.voteAverage,
        voteCount: moviedb.voteCount,
        tagline: moviedb.tagline,
        homepage: moviedb.homepage,
      );
}
