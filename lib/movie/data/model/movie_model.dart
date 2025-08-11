import 'package:movie_app/movie/domain/entity/movie.dart';

class MovieModel extends Movie {
  const MovieModel({
    required super.backdropPath,
    required super.title,
    required super.overview,
    required super.id,
    required super.genreIds,
    required super.voteAverage,
    required super.releaseDate,
  });

  factory MovieModel.fromJson(Map<String, dynamic> json) => MovieModel(
    releaseDate: json['release_date'],
    backdropPath: json['backdrop_path'],
    title: json['title'],
    overview: json['overview'],
    id: json['id'],
    genreIds: List<int>.from(json['genre_ids'].map((e) => e)),
    voteAverage: json['vote_average'],
  );
}
