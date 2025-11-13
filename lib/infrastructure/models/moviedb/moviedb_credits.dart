class CreditsResponse {
  final int id;
  final List<CastMovieDB> cast;
  final List<CrewMovieDB> crew;

  CreditsResponse({required this.id, required this.cast, required this.crew});

  factory CreditsResponse.fromJson(Map<String, dynamic> json) =>
      CreditsResponse(
        id: json["id"],
        cast: json["cast"] != null
            ? List<CastMovieDB>.from(
                json["cast"].map((x) => CastMovieDB.fromJson(x)),
              )
            : [],
        crew: json["crew"] != null
            ? List<CrewMovieDB>.from(
                json["crew"].map((x) => CrewMovieDB.fromJson(x)),
              )
            : [],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "cast": List<dynamic>.from(cast.map((x) => x.toJson())),
    "crew": List<dynamic>.from(crew.map((x) => x.toJson())),
  };
}

class CastMovieDB {
  final bool adult;
  final int? gender;
  final int id;
  final String? knownForDepartment;
  final String? name;
  final int? order;
  final String? profilePath;
  final int? castId;
  final String? character;
  final String? creditId;

  CastMovieDB({
    required this.adult,
    this.gender,
    required this.id,
    this.knownForDepartment,
    this.name,
    this.order,
    this.profilePath,
    this.castId,
    this.character,
    this.creditId,
  });

  factory CastMovieDB.fromJson(Map<String, dynamic> json) => CastMovieDB(
    adult: json["adult"] ?? false,
    gender: json["gender"],
    id: json["id"],
    knownForDepartment: json["known_for_department"],
    name: json["name"],
    order: json["order"],
    profilePath: json["profile_path"],
    castId: json["cast_id"],
    character: json["character"],
    creditId: json["credit_id"],
  );

  Map<String, dynamic> toJson() => {
    "adult": adult,
    "gender": gender,
    "id": id,
    "known_for_department": knownForDepartment,
    "name": name,
    "order": order,
    "profile_path": profilePath,
    "cast_id": castId,
    "character": character,
    "credit_id": creditId,
  };
}

class CrewMovieDB {
  final bool adult;
  final int? gender;
  final int id;
  final String? knownForDepartment;
  final String? name;
  final String? profilePath;
  final String? creditId;
  final String? department;
  final String? job;

  CrewMovieDB({
    required this.adult,
    this.gender,
    required this.id,
    this.knownForDepartment,
    this.name,
    this.profilePath,
    this.creditId,
    this.department,
    this.job,
  });

  factory CrewMovieDB.fromJson(Map<String, dynamic> json) => CrewMovieDB(
    adult: json["adult"] ?? false,
    gender: json["gender"],
    id: json["id"],
    knownForDepartment: json["known_for_department"],
    name: json["name"],
    profilePath: json["profile_path"],
    creditId: json["credit_id"],
    department: json["department"],
    job: json["job"],
  );

  Map<String, dynamic> toJson() => {
    "adult": adult,
    "gender": gender,
    "id": id,
    "known_for_department": knownForDepartment,
    "name": name,
    "profile_path": profilePath,
    "credit_id": creditId,
    "department": department,
    "job": job,
  };
}
