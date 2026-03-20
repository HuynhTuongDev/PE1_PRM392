import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/movie.dart';
import '../providers/favorite_provider.dart';

class MovieDetailScreen extends StatelessWidget {
  final Movie movie;

  const MovieDetailScreen({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    final favoriteProvider = context.watch<FavoriteProvider>();
    final isFavorite = favoriteProvider.isFavorite(movie.id);

    return Scaffold(
      backgroundColor: const Color(0xFF1A0D0D),
      body: Stack(
        children: [
          // Background Gradient Poster
          Container(
            height: MediaQuery.of(context).size.height * 0.7,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(movie.posterPath),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(Colors.black.withValues(alpha: 0.4), BlendMode.darken),
              ),
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.transparent, Color(0xFF1A0D0D)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0.3, 0.7],
                ),
              ),
            ),
          ),
          
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: MediaQuery.of(context).size.height * 0.45),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${movie.title} (${movie.year})',
                        style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Color(0xFFC82828), size: 24),
                          const SizedBox(width: 8),
                          Text(
                            '${movie.rating} / 5',
                            style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(width: 16),
                          _MetaBadge(text: 'PG-13'),
                          const SizedBox(width: 8),
                          _MetaBadge(text: '2h 28m'),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Wrap(
                        spacing: 8,
                        children: movie.genres.map((genre) => _GenreTag(label: genre)).toList(),
                      ),
                      const SizedBox(height: 32),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFC82828),
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 56),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        onPressed: () => _showTrailerDialog(context, movie.title),
                        icon: const Icon(Icons.play_arrow, size: 32),
                        label: const Text('Watch Trailer', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(height: 32),
                      const Text('Synopsis', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      _ExpandableText(text: movie.overview),
                      const SizedBox(height: 32),
                      const Text('DIRECTOR', style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      const Text('Christopher Nolan', style: TextStyle(color: Colors.white, fontSize: 16)),
                      const SizedBox(height: 24),
                       const Text('CAST', style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      const Text('Leonardo DiCaprio, Joseph Gordon-Levitt, Elliot Page', style: TextStyle(color: Colors.white, fontSize: 16)),
                      const SizedBox(height: 48),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Header Buttons
          Positioned(
            top: MediaQuery.of(context).padding.top + 16,
            left: 16,
            child: _CircleButton(
              icon: Icons.arrow_back,
              onPressed: () => Navigator.pop(context),
            ),
          ),
          Positioned(
            top: MediaQuery.of(context).padding.top + 16,
            right: 16,
            child: _CircleButton(
              icon: isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? const Color(0xFFC82828) : Colors.white,
              onPressed: () => favoriteProvider.toggleFavorite(movie.id),
            ),
          ),
        ],
      ),
    );
  }

  void _showTrailerDialog(BuildContext context, String title) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF251818),
        title: Text('Watching $title...', style: const TextStyle(color: Colors.white)),
        content: AspectRatio(
          aspectRatio: 16/9,
          child: Container(
            color: Colors.black,
            child: const Center(child: Icon(Icons.play_circle_fill, color: Colors.white, size: 64)),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close', style: TextStyle(color: Color(0xFFC82828)))),
        ],
      ),
    );
  }
}

class _MetaBadge extends StatelessWidget {
  final String text;
  const _MetaBadge({required this.text});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF251818),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Text(text, style: const TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold)),
    );
  }
}

class _GenreTag extends StatelessWidget {
  final String label;
  const _GenreTag({required this.label});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF251818),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFC82828).withValues(alpha: 0.5)),
      ),
      child: Text(label, style: const TextStyle(color: Color(0xFFC82828), fontWeight: FontWeight.bold)),
    );
  }
}

class _CircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final Color color;
  const _CircleButton({required this.icon, required this.onPressed, this.color = Colors.white});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.black45),
      child: IconButton(icon: Icon(icon, color: color), onPressed: onPressed),
    );
  }
}

class _ExpandableText extends StatefulWidget {
  final String text;
  const _ExpandableText({required this.text});
  @override
  State<_ExpandableText> createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<_ExpandableText> {
  bool isExpanded = false;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.text,
          maxLines: isExpanded ? null : 3,
          overflow: isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
          style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 16, height: 1.5),
        ),
        TextButton(
          onPressed: () => setState(() => isExpanded = !isExpanded),
          style: TextButton.styleFrom(padding: EdgeInsets.zero),
          child: Text(
            isExpanded ? 'Show less' : 'Read more',
            style: const TextStyle(color: Color(0xFFC82828), fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}
