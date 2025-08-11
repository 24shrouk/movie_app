import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/usecase/base_use_case.dart';
import 'package:movie_app/core/utils/enums.dart';
import 'package:movie_app/movie/domain/usecase/playing_now_movies_usecase.dart';
import 'package:movie_app/movie/domain/usecase/popular_movies_usecase.dart';
import 'package:movie_app/movie/domain/usecase/top_rated_movies_usecase.dart';
import 'package:movie_app/movie/presentation/controller/movie_bloc/movie_event.dart';
import 'package:movie_app/movie/presentation/controller/movie_bloc/movie_state.dart';

class MoviesBloc extends Bloc<MovieEvent, MovieState> {
  final PlayingNowMoviesUsecase playingNowMoviesUsecase;
  final PopularMoviesUsecase popularMoviesUsecase;
  final TopRatedMoviesUsecase topRatedMoviesUsecase;

  MoviesBloc(
    this.playingNowMoviesUsecase,
    this.popularMoviesUsecase,
    this.topRatedMoviesUsecase,
  ) : super(MovieState()) {
    on<GetNowPlayingMoviesEvent>(_getNowPlayingMovies);

    on<GetPopularMoviesEvent>(_getPopularMovies);

    on<GetTopRatedMoviesEvent>(_getTopRatedMovies);
  }

  FutureOr<void> _getNowPlayingMovies(
    GetNowPlayingMoviesEvent event,
    Emitter<MovieState> emit,
  ) async {
    final result = await playingNowMoviesUsecase.call(NoParamters());
    result.fold(
      (l) => emit(
        state.copyWith(
          nowPlayingMessage: l.message,
          nowPlayingState: RequestState.error,
        ),
      ),
      (r) => emit(
        state.copyWith(
          nowPlayingMovies: r,
          nowPlayingState: RequestState.loaded,
        ),
      ),
    );
  }

  FutureOr<void> _getPopularMovies(
    GetPopularMoviesEvent event,
    Emitter<MovieState> emit,
  ) async {
    final result = await popularMoviesUsecase.call(NoParamters());
    result.fold(
      (l) => emit(
        state.copyWith(
          popularMessage: l.message,
          popularState: RequestState.error,
        ),
      ),
      (r) => emit(
        state.copyWith(popularMovies: r, popularState: RequestState.loaded),
      ),
    );
  }

  FutureOr<void> _getTopRatedMovies(
    GetTopRatedMoviesEvent event,
    Emitter<MovieState> emit,
  ) async {
    final result = await topRatedMoviesUsecase.call(NoParamters());
    result.fold(
      (l) => emit(
        state.copyWith(
          topRatedMessage: l.message,
          topRatedState: RequestState.error,
        ),
      ),
      (r) => emit(
        state.copyWith(topRatedMovies: r, topRatedState: RequestState.loaded),
      ),
    );
  }
}
