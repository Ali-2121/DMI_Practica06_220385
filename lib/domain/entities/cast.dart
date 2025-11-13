class Cast {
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

  Cast({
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
}
