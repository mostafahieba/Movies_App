// search_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/Features/Nowplay/logic/search_state.dart';
import 'package:movies_app/Features/Nowplay/service/movie_service.dart';

import 'package:movies_app/Features/Nowplay/repository/movie_repository.dart';

class SearchCubit extends Cubit<SearchState> {
  final MovieRepository repository;

  SearchCubit(this.repository) : super(const SearchState());

  Future<void> searchMovies(String query) async {
    if (query.isEmpty) return; // لو مفيش كتابة متبحثش
    emit(state.copyWith(isLoading: true, error: null));

    try {
      final results = await repository.searchMovies(query);
      emit(state.copyWith(results: results, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }
}
