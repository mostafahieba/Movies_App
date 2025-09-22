import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/Features/Nowplay/logic/movies_state.dart';
import 'package:movies_app/Features/Nowplay/repository/movie_repository.dart';
import 'package:movies_app/Features/Nowplay/service/movie_service.dart';

class MovieCubit extends Cubit<MovieState> {
  final MovieRepository repository;

  MovieCubit(this.repository) : super(const MovieState());

  Future<void> fetchAllMovies() async {
    emit(state.copyWith(isLoading: true));

    try {
      final popular = await repository.getPopularMovies();
      final nowPlaying = await repository.getNowPlayingMovies();
      final topRated = await repository.getTopRatedMovies();
      final upcoming = await repository.getUpcomingMovies();

      emit(
        state.copyWith(
          popular: popular,
          nowPlaying: nowPlaying,
          topRated: topRated,
          upcoming: upcoming,
          isLoading: false,
        ),
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> fetchMovieDetails(int movieId) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final movie = await repository.getMovieDetails(movieId);
      final similar = await repository.getSimilarMovies(movieId);
      emit(state.copyWith(
        isLoading: false,
        movieDetails: movie,
        similarMovies: similar,
      ));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> searchMovies(String query) async {
    emit(state.copyWith(isLoading: true));
    try {
      final results = await repository.searchMovies(query);
      emit(state.copyWith(searchResults: results, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }
  Future<void> fetchMovieTrailer(int movieId) async {
    try {
      emit(state.copyWith(isLoading: true));
      final trailerUrl = await repository.getMovieTrailer(movieId);
      emit(state.copyWith(isLoading: false, trailerUrl: trailerUrl));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }


}
