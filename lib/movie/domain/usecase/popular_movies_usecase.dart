import 'package:dartz/dartz.dart';
import 'package:movie_app/core/error/failure.dart';
import 'package:movie_app/core/usecase/base_use_case.dart';
import 'package:movie_app/movie/domain/entity/movie.dart';
import 'package:movie_app/movie/domain/repository/base_movie_repository.dart';

class PopularMoviesUsecase extends BaseUseCase<List<Movie>, NoParamters> {
  BaseMovieRepository movieRepository;
  PopularMoviesUsecase(this.movieRepository);

  @override
  Future<Either<Failure, List<Movie>>> call(NoParamters noParamters) async {
    return await movieRepository.getPopularMovies();
  }
}
