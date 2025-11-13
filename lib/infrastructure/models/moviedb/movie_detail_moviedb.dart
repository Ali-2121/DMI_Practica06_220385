class MovieDetailMovieDB {
  final bool adult;
  final String backdropPath;
  final List<Genre> genres;
  final int id;
  final String originalLanguage;
  final String originalTitle;
  final String overview;
  final double popularity;
  final String posterPath;
  final DateTime releaseDate;
  final int runtime;
  final String title;
  final double voteAverage;
  final int voteCount;
  final String tagline;
  final String? homepage;

  MovieDetailMovieDB({
    required this.adult,
    required this.backdropPath,
    required this.genres,
    required this.id,
    required this.originalLanguage,
    required this.originalTitle,
    required this.overview,
    required this.popularity,
    required this.posterPath,
    required this.releaseDate,
    required this.runtime,
    required this.title,
    required this.voteAverage,
    required this.voteCount,
    required this.tagline,
    this.homepage,
  });

  factory MovieDetailMovieDB.fromJson(Map<String, dynamic> json) =>
      MovieDetailMovieDB(
        adult: json["adult"] ?? false,
        backdropPath: json["backdrop_path"] ?? '',
        genres: json["genres"] != null
            ? List<Genre>.from(json["genres"].map((x) => Genre.fromJson(x)))
            : [],
        id: json["id"],
        originalLanguage: json["original_language"] ?? '',
        originalTitle: json["original_title"] ?? '',
        overview: json["overview"] ?? '',
        popularity: json["popularity"]?.toDouble() ?? 0.0,
        posterPath: json["poster_path"] ?? '',
        releaseDate:
            (json["release_date"] != null &&
                json["release_date"].toString().isNotEmpty)
            ? DateTime.tryParse(json["release_date"]) ?? DateTime(1900)
            : DateTime(1900),
        runtime: json["runtime"] ?? 0,
        title: json["title"] ?? '',
        voteAverage: json["vote_average"]?.toDouble() ?? 0.0,
        voteCount: json["vote_count"] ?? 0,
        tagline: json["tagline"] ?? '',
        homepage: json["homepage"],
      );

  Map<String, dynamic> toJson() => {
    "adult": adult,
    "backdrop_path": backdropPath,
    "genres": List<dynamic>.from(genres.map((x) => x.toJson())),
    "id": id,
    "original_language": originalLanguage,
    "original_title": originalTitle,
    "overview": overview,
    "popularity": popularity,
    "poster_path": posterPath,
    "release_date":
        "${releaseDate.year.toString().padLeft(4, '0')}-${releaseDate.month.toString().padLeft(2, '0')}-${releaseDate.day.toString().padLeft(2, '0')}",
    "runtime": runtime,
    "title": title,
    "vote_average": voteAverage,
    "vote_count": voteCount,
    "tagline": tagline,
    "homepage": homepage,
  };
}

class Genre {
  final int id;
  final String name;

  Genre({required this.id, required this.name});

  factory Genre.fromJson(Map<String, dynamic> json) =>
      Genre(id: json["id"], name: json["name"] ?? '');

  Map<String, dynamic> toJson() => {"id": id, "name": name};
}
