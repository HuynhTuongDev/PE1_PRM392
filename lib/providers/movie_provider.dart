import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../data/movie_repository.dart';

class MovieProvider with ChangeNotifier {
  final List<Movie> _allMovies = MovieRepository.sampleMovies;

  List<Movie> get allMovies => _allMovies;
  
  // Method to get filtered movies
  List<Movie> getFilteredMovies({
    required String query,
    required String? genre,
    required RangeValues yearRange,
    required double minRating,
  }) {
    return _allMovies.where((movie) {
      final matchesQuery = query.isEmpty || 
        movie.title.toLowerCase().contains(query.toLowerCase()) ||
        movie.overview.toLowerCase().contains(query.toLowerCase());
      
      final matchesGenre = genre == null || movie.genres.contains(genre);
      
      final matchesYear = movie.year >= yearRange.start && movie.year <= yearRange.end;
      
      final matchesRating = movie.rating >= minRating;
      
      return matchesQuery && matchesGenre && matchesYear && matchesRating;
    }).toList();
  }
}
