import 'package:get_it/get_it.dart';
import 'package:movie_app/movie/data/data-source/movie_remote_data_source.dart';
import 'package:movie_app/movie/data/repository/movies_repository.dart';
import 'package:movie_app/movie/domain/repository/base_movie_repository.dart';
import 'package:movie_app/movie/domain/usecase/get_movie_details_usecase.dart';
import 'package:movie_app/movie/domain/usecase/get_recommandation_usecase.dart';
import 'package:movie_app/movie/domain/usecase/playing_now_movies_usecase.dart';
import 'package:movie_app/movie/domain/usecase/popular_movies_usecase.dart';
import 'package:movie_app/movie/domain/usecase/top_rated_movies_usecase.dart';
import 'package:movie_app/movie/presentation/controller/movie_bloc/movie_bloc.dart';
import 'package:movie_app/movie/presentation/controller/movie_details_bloc/movie_details_bloc.dart';

final sl = GetIt.instance;

class ServiceLocator {
  void init() {
    //Bloc

    sl.registerFactory(() => MoviesBloc(sl(), sl(), sl()));
    sl.registerFactory(() => MovieDetailsBloc(sl(), sl()));

    // Use case

    sl.registerLazySingleton(() => PlayingNowMoviesUsecase(sl()));
    sl.registerLazySingleton(() => PopularMoviesUsecase(sl()));
    sl.registerLazySingleton(() => TopRatedMoviesUsecase(sl()));
    sl.registerLazySingleton(() => GetMovieDetailsUsecase(sl()));
    sl.registerLazySingleton(() => GetRecommandationUsecase(sl()));

    // Repository

    sl.registerLazySingleton<BaseMovieRepository>(() => MoviesRepository(sl()));

    // Data Source

    sl.registerLazySingleton<BaseMovieRemoteDataSource>(
      () => MovieRemoteDataSource(),
    );
  }
}
