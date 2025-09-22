// search_state.dart
import 'package:equatable/equatable.dart';
import 'package:movies_app/Features/Nowplay/models/movie_model.dart';

class SearchState extends Equatable {
  final bool isLoading;
  final List<Movie> results;
  final String? error;

  const SearchState({
    this.isLoading = false,
    this.results = const [],
    this.error,
  });

  SearchState copyWith({
    bool? isLoading,
    List<Movie>? results,
    String? error,
  }) {
    return SearchState(
      isLoading: isLoading ?? this.isLoading,
      results: results ?? this.results,
      error: error,
    );
  }

  @override
  List<Object?> get props => [isLoading, results, error];
}
