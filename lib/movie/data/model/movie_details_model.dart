import 'package:movie_app/movie/data/model/geners_model.dart';
import 'package:movie_app/movie/domain/entity/movie_details.dart';

class MovieDetailsModel extends MovieDetails {
  const MovieDetailsModel({
    required super.geners,
    required super.backdropPath,
    required super.id,
    required super.overView,
    required super.releaseDate,
    required super.runTime,
    required super.title,
    required super.voteAverage,
  });

  factory MovieDetailsModel.fromJson(Map<String, dynamic> json) {
    return MovieDetailsModel(
      geners: List<GenersModel>.from(
        json['genres'].map((x) => GenersModel.fromJson(x)),
      ),
      backdropPath: json['backdrop_path'],
      id: json['id'],
      overView: json['overview'],
      releaseDate: json['release_date'],
      runTime: json['runtime'],
      title: json['title'],
      voteAverage: json['vote_average'].toDouble(),
    );
  }
}
