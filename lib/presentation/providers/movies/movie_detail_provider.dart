import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cinemapedia_220385/domain/entities/movie_detail.dart';
import 'package:cinemapedia_220385/presentation/providers/movies/movies_repository_provider.dart';

final movieDetailProvider = FutureProvider.family<MovieDetail, int>((ref, movieId) {
  final moviesRepository = ref.watch(movieRepositoryProvider);
  return moviesRepository.getMovieDetail(movieId);
});
