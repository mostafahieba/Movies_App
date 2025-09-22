import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/Features/Nowplay/logic/favorites_cubit.dart';
import 'package:movies_app/Features/Nowplay/logic/movies_cubit.dart';
import 'package:movies_app/Features/Nowplay/logic/movies_state.dart';
import 'package:movies_app/Features/Nowplay/models/movie_model.dart';
import 'package:url_launcher/url_launcher.dart';

class MovieDetailsScreen extends StatefulWidget {
  final int movieId;

  const MovieDetailsScreen({super.key, required this.movieId});

  @override
  State<MovieDetailsScreen> createState() => _MovieDetailsScreenState();
}

class _MovieDetailsScreenState extends State<MovieDetailsScreen> {
  @override
  void initState() {
    super.initState();
    final movieCubit = context.read<MovieCubit>();
    movieCubit.fetchMovieDetails(widget.movieId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: BlocBuilder<MovieCubit, MovieState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.red),
            );
          }
          if (state.error != null) {
            return Center(
              child: Text(
                "Error: ${state.error}",
                style: const TextStyle(color: Colors.white),
              ),
            );
          }
          if (state.movieDetails == null) {
            return const Center(
              child: Text(
                "No details available",
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          final movie = state.movieDetails!;
          final similarMovies = state.similarMovies ?? [];

          return Stack(
            children: [

              if (movie.backdropPath != null)
                Image.network(
                  "https://image.tmdb.org/t/p/w780${movie.backdropPath}",
                  width: double.infinity,
                  height: 350,
                  fit: BoxFit.cover,
                ),


              Container(
                height: 350,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.black.withOpacity(0.9),
                      Colors.black.withOpacity(0.3),
                      Colors.black,
                    ],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),
              ),


              SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 40),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      child: Row(
                        children: [
                          IconButton(
                            icon: const Icon(
                              Icons.arrow_back,
                              color: Colors.white,
                            ),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 80),
                    Center(
                      child: Column(
                        children: [
                          /// عنوان الفيلم
                          Text(
                            movie.title,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),

                          const SizedBox(height: 15),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [

                              ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: Colors.black,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 25,
                                    vertical: 12,
                                  ),
                                ),
                                icon: const Icon(Icons.play_arrow, size: 28),
                                label: const Text(
                                  "show trailer",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                onPressed: () async {
                                  final cubit = context.read<MovieCubit>();
                                  await cubit.fetchMovieTrailer(movie.id);

                                  final trailerUrl = cubit.state.trailerUrl;
                                  if (trailerUrl != null) {
                                    launchUrl(
                                      Uri.parse(trailerUrl),
                                      mode: LaunchMode.externalApplication,
                                    );
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                          content:
                                          Text("No trailer available")),
                                    );
                                  }
                                },
                              ),

                              const SizedBox(width: 12),


                              ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.grey.shade800,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                                ),
                                icon: BlocBuilder<FavoritesCubit, List<Movie>>(
                                  builder: (context, favorites) {
                                    final isFav = favorites.any((m) => m.id == movie.id);
                                    return Icon(
                                      isFav ? Icons.check : Icons.add,
                                      size: 28,
                                      color: isFav ? Colors.red : Colors.white,
                                    );
                                  },
                                ),
                                label: BlocBuilder<FavoritesCubit, List<Movie>>(
                                  builder: (context, favorites) {
                                    final isFav = favorites.any((m) => m.id == movie.id);
                                    return Text(
                                      isFav ? "Added" : "My Favorite",
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    );
                                  },
                                ),
                                onPressed: () {
                                  context.read<FavoritesCubit>().toggleFavorite(movie);
                                },
                              )

                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),


                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.star,
                                color: Colors.amber,
                                size: 22,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                "${movie.voteAverage} / 10 "
                                    "(${movie.voteCount} votes)",
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Release Date: ${movie.releaseDate}",
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 20),

                          const Text(
                            "Overview",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.red,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            movie.overview,
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),


                    if (similarMovies.isNotEmpty) ...[
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          "More Like This",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.red,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        height: 200,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: similarMovies.length,
                          itemBuilder: (context, index) {
                            final simMovie = similarMovies[index];
                            return GestureDetector(
                              onTap: () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => MovieDetailsScreen(
                                      movieId: simMovie.id,
                                    ),
                                  ),
                                );
                              },
                              child: Container(
                                width: 130,
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.network(
                                    "https://image.tmdb.org/t/p/w500${simMovie.posterPath}",
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
