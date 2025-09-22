
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class TrailerScreen extends StatefulWidget {
  final int movieId;

  const TrailerScreen({super.key, required this.movieId});

  @override
  State<TrailerScreen> createState() => _TrailerScreenState();
}

class _TrailerScreenState extends State<TrailerScreen> {
  String? videoKey;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchTrailer();
  }

  Future<void> fetchTrailer() async {
    try {
      final response = await Dio().get(
        "https://api.themoviedb.org/3/movie/${widget.movieId}/videos",
        queryParameters: {"api_key": "5a756191605a64feee85386bc3bea02d"},
      );

      final results = response.data["results"] as List;
      final trailer = results.firstWhere(
            (v) => v["site"] == "YouTube" && v["type"] == "Trailer",
        orElse: () => null,
      );

      if (trailer != null) {
        setState(() {
          videoKey = trailer["key"];
          isLoading = false;
        });
      } else {
        setState(() {
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text("Trailer", style: TextStyle(color: Colors.white)),
      ),
      body: Center(
        child: isLoading
            ? const CircularProgressIndicator()
            : videoKey == null
            ? const Text("No trailer available",
            style: TextStyle(color: Colors.white))
            : YoutubePlayer(
          controller: YoutubePlayerController(
            initialVideoId: videoKey!,
            flags: const YoutubePlayerFlags(autoPlay: true),
          ),
          showVideoProgressIndicator: true,
        ),
      ),
    );
  }
}
