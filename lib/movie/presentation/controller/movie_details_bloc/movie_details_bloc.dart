import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:movie_app/core/utils/enums.dart';
import 'package:movie_app/movie/domain/entity/movie_details.dart';
import 'package:movie_app/movie/domain/entity/recommendation.dart';
import 'package:movie_app/movie/domain/usecase/get_movie_details_usecase.dart';
import 'package:movie_app/movie/domain/usecase/get_recommandation_usecase.dart';
part 'movie_details_event.dart';
part 'movie_details_state.dart';

class MovieDetailsBloc extends Bloc<MovieDetailsEvent, MovieDetailsState> {
  MovieDetailsBloc(this.getMovieDetailsUsecase, this.getRecomendationUseCase)
    : super(MovieDetailsState()) {
    on<GetMovieDetailsEvent>(_getMovieDetails);
    on<GetMovieRecomendation>(_getRecommendationMovies);
  }

  final GetMovieDetailsUsecase getMovieDetailsUsecase;
  final GetRecommandationUsecase getRecomendationUseCase;

  FutureOr<void> _getMovieDetails(
    GetMovieDetailsEvent event,
    Emitter<MovieDetailsState> emit,
  ) async {
    final result = await getMovieDetailsUsecase(
      MovieDetailsParamter(movieId: event.id),
    );
    result.fold(
      (l) => emit(
        state.copyWith(
          movieDetailsState: RequestState.error,
          movieDetailsMessage: l.message,
        ),
      ),
      (r) => emit(
        state.copyWith(movieDetails: r, movieDetailsState: RequestState.loaded),
      ),
    );
  }

  FutureOr<void> _getRecommendationMovies(
    GetMovieRecomendation event,
    Emitter<MovieDetailsState> emit,
  ) async {
    final result = await getRecomendationUseCase(
      RecommandationParamters(event.id),
    );
    result.fold(
      (l) => emit(
        state.copyWith(
          recommendationState: RequestState.error,
          recommendationMessage: l.message,
        ),
      ),
      (r) => emit(
        state.copyWith(
          recommendations: r,
          recommendationState: RequestState.loaded,
        ),
      ),
    );
  }
}
