import 'package:cinemapedia_220385/domain/entities/cast.dart';
import 'package:cinemapedia_220385/infrastructure/models/moviedb/moviedb_credits.dart';

class CastMapper {
  static Cast castDBToEntity(CastMovieDB castDB) => Cast(
    adult: castDB.adult,
    gender: castDB.gender,
    id: castDB.id,
    knownForDepartment: castDB.knownForDepartment,
    name: castDB.name ?? 'Unknown',
    order: castDB.order,
    profilePath: castDB.profilePath,
    castId: castDB.castId,
    character: castDB.character ?? 'Unknown Character',
    creditId: castDB.creditId,
  );
}
