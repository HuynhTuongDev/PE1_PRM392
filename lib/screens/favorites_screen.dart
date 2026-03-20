import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/favorite_provider.dart';
import '../providers/movie_provider.dart';
import '../models/movie.dart';
import 'detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favoriteProvider = context.watch<FavoriteProvider>();
    final movieProvider = context.watch<MovieProvider>();
    
    final favoritesList = movieProvider.allMovies
        .where((m) => favoriteProvider.isFavorite(m.id))
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xFF1A0D0D),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('My Favorites', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () => favoriteProvider.refresh(),
        child: Column(
          children: [
            if (favoritesList.isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                child: Row(
                  children: [
                    Text('${favoritesList.length} MOVIES SAVED', style: const TextStyle(color: Color(0xFFC82828), fontWeight: FontWeight.bold, fontSize: 12)),
                  ],
                ),
              ),
            Expanded(
              child: favoritesList.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.movie_outlined, size: 80, color: Colors.grey.withValues(alpha: 0.5)),
                          const SizedBox(height: 16),
                          const Text('No movies favorited yet', style: TextStyle(color: Colors.grey, fontSize: 18)),
                          const SizedBox(height: 8),
                          const Text('Find more movies to add', style: TextStyle(color: Colors.grey, fontSize: 14)),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: favoritesList.length,
                      itemBuilder: (context, index) {
                        final movie = favoritesList[index];
                        return _FavoriteItem(movie: movie);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FavoriteItem extends StatelessWidget {
  final Movie movie;

  const _FavoriteItem({required this.movie});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MovieDetailScreen(movie: movie),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF251818),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Hero(
              tag: 'movie-poster-${movie.id}',
              child: Container(
                width: 80,
                height: 120,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(
                    image: NetworkImage(movie.posterPath),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        movie.rating.toString(),
                        style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    movie.title,
                    style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${movie.year} • ${movie.genres.join(", ")}',
                    style: const TextStyle(color: Color(0xFFC82828), fontSize: 13),
                  ),
                  const SizedBox(height: 8),
                   Text(
                    movie.overview,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 12),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.heart_broken_rounded, color: Color(0xFFC82828)),
              onPressed: () {
                context.read<FavoriteProvider>().toggleFavorite(movie.id);
              },
            ),
          ],
        ),
      ),
    );
  }
}
