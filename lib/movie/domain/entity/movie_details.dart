import 'package:equatable/equatable.dart';
import 'package:movie_app/movie/domain/entity/geners.dart';

class MovieDetails extends Equatable {
  final List<Geners> geners;
  final String backdropPath;
  final int id;
  final String overView;
  final String releaseDate;
  final int runTime;
  final String title;
  final double voteAverage;

  const MovieDetails({
    required this.geners,
    required this.backdropPath,
    required this.id,
    required this.overView,
    required this.releaseDate,
    required this.runTime,
    required this.title,
    required this.voteAverage,
  });

  @override
  List<Object?> get props => [
    geners,
    backdropPath,
    id,
    overView,
    releaseDate,
    runTime,
    title,
    voteAverage,
  ];
}
