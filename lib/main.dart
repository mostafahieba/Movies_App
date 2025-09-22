import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/Features/Nowplay/logic/favorites_cubit.dart';
import 'package:movies_app/Features/Nowplay/logic/movies_cubit.dart';
import 'package:movies_app/Features/Nowplay/logic/search_cubit.dart';
import 'package:movies_app/Features/Nowplay/now_playing_screen.dart';
import 'package:movies_app/Features/Nowplay/repository/movie_repository.dart';
import 'package:movies_app/Features/Nowplay/service/movie_service.dart';
import 'package:movies_app/Features/Onboarding.dart';


import 'package:movies_app/Features/splash_screen.dart';
import 'package:movies_app/main_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://baxnzyjzfffodldfxyvz.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJheG56eWp6ZmZmb2RsZGZ4eXZ6Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTcyMzI1MDcsImV4cCI6MjA3MjgwODUwN30.HNUg3fTqnyJupAE4bY8LyaisfcJAnzSO_bd9yEMv_dE',
  );

  final movieService = MovieService();
  final movieRepository = MovieRepository(movieService);

  runApp(MyApp(movieRepository: movieRepository));
}

class MyApp extends StatelessWidget {
  final MovieRepository? movieRepository;
  const MyApp({super.key, this.movieRepository});

  @override
  Widget build(BuildContext context) {
    final repo = movieRepository ?? MovieRepository(MovieService());

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => MovieCubit(repo)..fetchAllMovies(),),
        BlocProvider(create: (_) => SearchCubit(repo)),
        BlocProvider(create: (_) => FavoritesCubit()),







      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const SplashScreen(),
      ),
    );
  }
}

