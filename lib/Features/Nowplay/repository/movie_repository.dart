import 'package:dio/dio.dart';

class MovieService {
  final Dio _dio = Dio(BaseOptions(baseUrl: "https://api.themoviedb.org/3/"));

  final String apiKey = "5a756191605a64feee85386bc3bea02d"; // 🔑 API KEY

  /// 🎬 Popular
  Future<Map<String, dynamic>> getPopularMovies() async {
    final response = await _dio.get(
      "movie/popular",
      queryParameters: {"api_key": apiKey, "language": "en-US", "page": 1},
    );
    return response.data;
  }

  /// 🎬 Now Playing
  Future<Map<String, dynamic>> getNowPlayingMovies() async {
    final response = await _dio.get(
      "movie/now_playing",
      queryParameters: {"api_key": apiKey, "language": "en-US", "page": 1},
    );
    return response.data;
  }

  /// 🎬 Top Rated
  Future<Map<String, dynamic>> getTopRatedMovies() async {
    final response = await _dio.get(
      "movie/top_rated",
      queryParameters: {"api_key": apiKey, "language": "en-US", "page": 1},
    );
    return response.data;
  }

  /// 🎬 Upcoming
  Future<Map<String, dynamic>> getUpcomingMovies() async {
    final response = await _dio.get(
      "movie/upcoming",
      queryParameters: {"api_key": apiKey, "language": "en-US", "page": 1},
    );
    return response.data;
  }

  /// 🎬 Movie Details
  Future<Map<String, dynamic>> getMovieDetails(int movieId) async {
    final response = await _dio.get(
      "movie/$movieId",
      queryParameters: {"api_key": apiKey, "language": "en-US"},
    );
    return response.data;
  }

  /// 🎬 Similar Movies
  Future<Map<String, dynamic>> getSimilarMovies(int movieId) async {
    final response = await _dio.get(
      "movie/$movieId/similar",
      queryParameters: {"api_key": apiKey, "language": "en-US", "page": 1},
    );
    return response.data;
  }

  /// 🔍 Search Movies
  Future<Map<String, dynamic>> searchMovies(String query) async {
    final response = await _dio.get(
      "search/movie",
      queryParameters: {
        "api_key": apiKey,
        "language": "en-US",
        "query": query,
        "page": 1,
      },
    );
    return response.data;
  }

  /// 🎬 Movie Trailer
  Future<Map<String, dynamic>> getMovieTrailer(int movieId) async {
    final response = await _dio.get(
      "movie/$movieId/videos",
      queryParameters: {"api_key": apiKey, "language": "en-US"},
    );
    return response.data;
  }
}
