import 'package:movies_app/Features/Nowplay/models/movie_model.dart';
import 'package:movies_app/Features/Nowplay/repository/movie_repository.dart';
import 'package:movies_app/Features/Nowplay/service/movie_service.dart';

class MovieRepository {
  final MovieService _service;

  MovieRepository(this._service);

  // 🎬 Popular
  Future<List<Movie>> getPopularMovies() async {
    final data = await _service.getPopularMovies();
    return (data["results"] as List)
        .map((json) => Movie.fromJson(json))
        .toList();
  }

  // 🎬 Now Playing
  Future<List<Movie>> getNowPlayingMovies() async {
    final data = await _service.getNowPlayingMovies();
    return (data["results"] as List)
        .map((json) => Movie.fromJson(json))
        .toList();
  }

  // 🎬 Top Rated
  Future<List<Movie>> getTopRatedMovies() async {
    final data = await _service.getTopRatedMovies();
    return (data["results"] as List)
        .map((json) => Movie.fromJson(json))
        .toList();
  }

  // 🎬 Upcoming
  Future<List<Movie>> getUpcomingMovies() async {
    final data = await _service.getUpcomingMovies();
    return (data["results"] as List)
        .map((json) => Movie.fromJson(json))
        .toList();
  }

  // 🎬 Movie Details
  Future<Movie> getMovieDetails(int movieId) async {
    final data = await _service.getMovieDetails(movieId);
    return Movie.fromJson(data);
  }

  // 🎬 Similar Movies
  Future<List<Movie>> getSimilarMovies(int movieId) async {
    final data = await _service.getSimilarMovies(movieId);
    return (data["results"] as List)
        .map((json) => Movie.fromJson(json))
        .toList();
  }
  // 🔍 Search Movies
  Future<List<Movie>> searchMovies(String query) async {
    final data = await _service.searchMovies(query);
    return (data["results"] as List)
        .map((json) => Movie.fromJson(json))
        .toList();
  }
  // 🎬 Trailer
  Future<String?> getMovieTrailer(int movieId) async {
    final data = await _service.getMovieTrailer(movieId);
    final results = data["results"] as List;

    if (results.isNotEmpty) {
      final trailer = results.firstWhere(
            (video) => video["type"] == "Trailer" && video["site"] == "YouTube",
        orElse: () => null,
      );

      if (trailer != null) {
        return "https://www.youtube.com/watch?v=${trailer["key"]}";
      }
    }
    return null;
  }

}
