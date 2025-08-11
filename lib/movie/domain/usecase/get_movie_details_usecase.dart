import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:movie_app/core/error/failure.dart';
import 'package:movie_app/core/usecase/base_use_case.dart';
import 'package:movie_app/movie/domain/entity/movie_details.dart';
import 'package:movie_app/movie/domain/repository/base_movie_repository.dart';

class GetMovieDetailsUsecase
    extends BaseUseCase<MovieDetails, MovieDetailsParamter> {
  BaseMovieRepository baseMovieRepository;
  GetMovieDetailsUsecase(this.baseMovieRepository);
  @override
  Future<Either<Failure, MovieDetails>> call(
    MovieDetailsParamter paramters,
  ) async {
    return await baseMovieRepository.getMoviedetails(paramters);
  }
}

class MovieDetailsParamter extends Equatable {
  final int movieId;

  const MovieDetailsParamter({required this.movieId});

  @override
  List<Object?> get props => [movieId];
}
