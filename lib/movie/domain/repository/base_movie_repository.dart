import 'package:dartz/dartz.dart';
import 'package:movie_app/core/error/failure.dart';
import 'package:movie_app/movie/domain/entity/movie.dart';
import 'package:movie_app/movie/domain/entity/movie_details.dart';
import 'package:movie_app/movie/domain/entity/recommendation.dart';
import 'package:movie_app/movie/domain/usecase/get_movie_details_usecase.dart';
import 'package:movie_app/movie/domain/usecase/get_recommandation_usecase.dart';

abstract class BaseMovieRepository {
  Future<Either<Failure, List<Movie>>> getPlayingNowMovies();
  Future<Either<Failure, List<Movie>>> getPopularMovies();
  Future<Either<Failure, List<Movie>>> getTopRatedMovies();
  Future<Either<Failure, MovieDetails>> getMoviedetails(
    MovieDetailsParamter paramters,
  );
  Future<Either<Failure, List<Recommendation>>> getRecommendation(
    RecommandationParamters paramters,
  );
}
