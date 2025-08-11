import 'package:equatable/equatable.dart';

class Movie extends Equatable {
  final String backdropPath;
  final String title;
  final String overview;
  final int id;
  final List<int> genreIds;
  final num voteAverage;
  final String releaseDate;

  const Movie({
    required this.backdropPath,
    required this.title,
    required this.overview,
    required this.id,
    required this.genreIds,
    required this.voteAverage,
    required this.releaseDate,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    overview,
    genreIds,
    voteAverage,
    backdropPath,
    releaseDate,
  ];
}
