// Archivo que define la entidad Movie, que representa una película 
// Forma parte de la capa de dominio, donde se definen los modelos puros
class Movie {
  // Cada uno de estos campos representa un atributo que tiene la película.
  final bool adult;
  final String backdropPath;
  final List<String> genreIds;
  final int id;
  final String originalLanguage;
  final String originalTitle;
  final String overview;
  final double popularity;
  final String posterPath;
  final DateTime releaseDate;
  final String title;
  final bool video;
  final double voteAverage;
  final int voteCount;

  // Constructor con parámetros nombrados.
  //Cada campo tiene la palabra clave required, lo que significa que debe proporcionarse un valor al crear una instancia de Movie
  Movie({
    required this.adult,
    required this.backdropPath,
    required this.genreIds,
    required this.id,
    required this.originalLanguage,
    required this.originalTitle,
    required this.overview,
    required this.popularity,
    required this.posterPath,
    required this.releaseDate,
    required this.title,
    required this.video,
    required this.voteAverage,
    required this.voteCount
  });
}