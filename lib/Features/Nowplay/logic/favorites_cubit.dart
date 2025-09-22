
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/Features/Nowplay/models/movie_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class FavoritesCubit extends Cubit<List<Movie>> {
  FavoritesCubit() : super([]) {
    _loadFavorites();
  }


  void toggleFavorite(Movie movie) async {
    final updatedFavorites = [...state];

    if (updatedFavorites.any((m) => m.id == movie.id)) {
      updatedFavorites.removeWhere((m) => m.id == movie.id);
    } else {
      updatedFavorites.add(movie);
    }

    emit(updatedFavorites);
    await _saveFavorites(updatedFavorites);
  }


  Future<void> _saveFavorites(List<Movie> movies) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded =
    movies.map((movie) => jsonEncode(movie.toJson())).toList();
    await prefs.setStringList("favorites", encoded);
  }


  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = prefs.getStringList("favorites") ?? [];
    final movies = encoded
        .map((jsonStr) => Movie.fromJson(jsonDecode(jsonStr)))
        .toList();
    emit(movies);
  }
}
