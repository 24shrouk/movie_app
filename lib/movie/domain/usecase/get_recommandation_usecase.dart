import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:movie_app/core/error/failure.dart';
import 'package:movie_app/core/usecase/base_use_case.dart';
import 'package:movie_app/movie/domain/entity/recommendation.dart';
import 'package:movie_app/movie/domain/repository/base_movie_repository.dart';

class GetRecommandationUsecase
    extends BaseUseCase<List<Recommendation>, RecommandationParamters> {
  BaseMovieRepository baseMovieRepository;
  GetRecommandationUsecase(this.baseMovieRepository);
  @override
  Future<Either<Failure, List<Recommendation>>> call(
    RecommandationParamters paramters,
  ) async {
    return await baseMovieRepository.getRecommendation(paramters);
  }
}

class RecommandationParamters extends Equatable {
  final int id;

  const RecommandationParamters(this.id);

  @override
  List<Object?> get props => [id];
}
