import 'package:equatable/equatable.dart';
import 'package:movies_app/Features/Nowplay/models/movie_model.dart';

class MovieState extends Equatable {
  final List<Movie> popular;
  final List<Movie> nowPlaying;
  final List<Movie> topRated;
  final List<Movie> upcoming;
  final Movie? movieDetails;
  final List<Movie> similarMovies;
  final List<Movie> searchResults;
  final String? trailerUrl; //
  final bool isLoading;
  final String? error;

  const MovieState({
    this.popular = const [],
    this.nowPlaying = const [],
    this.topRated = const [],
    this.upcoming = const [],
    this.movieDetails,
    this.similarMovies = const [],
    this.searchResults = const [],
    this.trailerUrl, // default null
    this.isLoading = false,
    this.error,
  });

  MovieState copyWith({
    List<Movie>? popular,
    List<Movie>? nowPlaying,
    List<Movie>? topRated,
    List<Movie>? upcoming,
    Movie? movieDetails,
    List<Movie>? similarMovies,
    List<Movie>? searchResults,
    String? trailerUrl,
    bool? isLoading,
    String? error,
  }) {
    return MovieState(
      popular: popular ?? this.popular,
      nowPlaying: nowPlaying ?? this.nowPlaying,
      topRated: topRated ?? this.topRated,
      upcoming: upcoming ?? this.upcoming,
      movieDetails: movieDetails ?? this.movieDetails,
      similarMovies: similarMovies ?? this.similarMovies,
      searchResults: searchResults ?? this.searchResults,
      trailerUrl: trailerUrl ?? this.trailerUrl,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [
    popular,
    nowPlaying,
    topRated,
    upcoming,
    movieDetails,
    similarMovies,
    searchResults,
    trailerUrl,
    isLoading,
    error,
  ];
}
