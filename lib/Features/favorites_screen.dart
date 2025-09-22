
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:movies_app/Features/MovieDetailsScreen.dart';
import 'package:movies_app/Features/Nowplay/logic/favorites_cubit.dart';
import 'package:movies_app/Features/Nowplay/models/movie_model.dart';

class FavoritesScreen extends StatelessWidget {

  const FavoritesScreen({super.key,});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.brown,
        title: const Text(
          "My Favorites ❤️",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<FavoritesCubit, List<Movie>>(
        builder: (context, favMovies) {
          if (favMovies.isEmpty) {
            return const Center(
              child: Text(
                "No favorites yet 😢",
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.65,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: favMovies.length,
            itemBuilder: (context, index) {
              final movie = favMovies[index];
              final posterUrl = movie.posterPath != null
                  ? "https://image.tmdb.org/t/p/w500${movie.posterPath}"
                  : null;

              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MovieDetailsScreen(movieId: movie.id),
                    ),
                  );
                },
                child: Card(
                  color: Colors.grey[850],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    children: [
                      Expanded(
                        child: posterUrl != null
                            ? Image.network(
                          posterUrl,
                          fit: BoxFit.cover,
                          width: double.infinity,
                        )
                            : const Icon(Icons.broken_image,
                            size: 80, color: Colors.white),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(6.0),
                        child: Text(
                          movie.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
