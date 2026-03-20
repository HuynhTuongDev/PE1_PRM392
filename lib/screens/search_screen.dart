import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/movie_provider.dart';
import '../providers/filter_provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/movie_card.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final filter = context.watch<FilterProvider>();
    final movieProvider = context.watch<MovieProvider>();
    final themeProvider = context.watch<ThemeProvider>();
    
    final filteredMovies = movieProvider.getFilteredMovies(
      query: filter.searchQuery,
      genre: filter.selectedGenre,
      yearRange: filter.yearRange,
      minRating: filter.minRating,
    );

    final isDark = themeProvider.themeMode == ThemeMode.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: isDark ? Colors.white : Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Search & Filter', style: TextStyle(color: isDark ? Colors.white : Colors.black, fontWeight: FontWeight.bold)),
        actions: [
          TextButton(
            onPressed: () => filter.clearFilters(),
            child: const Text('Reset', style: TextStyle(color: Color(0xFFC82828))),
          )
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: TextField(
              onChanged: filter.updateSearchQuery,
              style: TextStyle(color: isDark ? Colors.white : Colors.black),
              decoration: InputDecoration(
                filled: true,
                fillColor: isDark ? const Color(0xFF251818) : Colors.grey[200],
                hintText: 'Search movies...',
                hintStyle: const TextStyle(color: Colors.grey),
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                suffixIcon: filter.searchQuery.isNotEmpty 
                    ? IconButton(
                        icon: const Icon(Icons.clear, color: Colors.grey),
                        onPressed: () => filter.updateSearchQuery(''),
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                const SizedBox(height: 16),
                const Text('GENRES', style: TextStyle(color: Color(0xFFC82828), fontWeight: FontWeight.bold, fontSize: 12)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: ['Action', 'Comedy', 'Drama', 'Sci-Fi', 'Thriller', 'Animation', 'Horror', 'Family', 'Crime', 'Adventure', 'Music']
                      .map((genre) => FilterChip(
                            label: Text(genre),
                            selected: filter.selectedGenre == genre,
                            onSelected: (selected) {
                              filter.updateGenre(selected ? genre : null);
                            },
                            backgroundColor: isDark ? const Color(0xFF251818) : Colors.grey[200],
                            selectedColor: const Color(0xFFC82828),
                            labelStyle: TextStyle(color: filter.selectedGenre == genre ? Colors.white : Colors.grey),
                          ))
                      .toList(),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('MINIMUM RATING', style: TextStyle(color: Color(0xFFC82828), fontWeight: FontWeight.bold, fontSize: 12)),
                    Text('${filter.minRating.toStringAsFixed(1)}+', style: const TextStyle(color: Color(0xFFC82828), fontWeight: FontWeight.bold)),
                  ],
                ),
                Slider(
                  value: filter.minRating,
                  min: 0,
                  max: 5,
                  divisions: 10,
                  activeColor: const Color(0xFFC82828),
                  inactiveColor: isDark ? const Color(0xFF251818) : Colors.grey[200],
                  onChanged: (val) => filter.updateMinRating(val),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('YEAR RANGE', style: TextStyle(color: Color(0xFFC82828), fontWeight: FontWeight.bold, fontSize: 12)),
                    Text('${filter.yearRange.start.toInt()} - ${filter.yearRange.end.toInt()}', style: TextStyle(color: isDark ? Colors.white : Colors.black, fontWeight: FontWeight.bold)),
                  ],
                ),
                RangeSlider(
                  values: filter.yearRange,
                  min: 1970,
                  max: 2025,
                  activeColor: const Color(0xFFC82828),
                  inactiveColor: isDark ? const Color(0xFF251818) : Colors.grey[200],
                  onChanged: (range) => filter.updateYearRange(range),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Text('Results (${filteredMovies.length})', style: TextStyle(color: isDark ? Colors.white : Colors.black, fontSize: 22, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 16),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.65,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: filteredMovies.length,
                  itemBuilder: (context, index) {
                    final movie = filteredMovies[index];
                    return MovieCard(movie: movie);
                  },
                ),
                const SizedBox(height: 48),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
