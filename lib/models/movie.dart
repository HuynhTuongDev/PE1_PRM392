
class Movie {
  final int id;
  final String title;
  final String overview;
  final double rating;
  final String posterPath;
  final List<String> genres;
  final int year;
  final bool isFavorite;

  Movie({
    required this.id,
    required this.title,
    required this.overview,
    required this.rating,
    required this.posterPath,
    required this.genres,
    required this.year,
    this.isFavorite = false,
  });

  Movie copyWith({
    int? id,
    String? title,
    String? overview,
    double? rating,
    String? posterPath,
    List<String>? genres,
    int? year,
    bool? isFavorite,
  }) {
    return Movie(
      id: id ?? this.id,
      title: title ?? this.title,
      overview: overview ?? this.overview,
      rating: rating ?? this.rating,
      posterPath: posterPath ?? this.posterPath,
      genres: genres ?? this.genres,
      year: year ?? this.year,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'overview': overview,
      'rating': rating,
      'posterPath': posterPath,
      'genres': genres,
      'year': year,
      'isFavorite': isFavorite,
    };
  }

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      overview: json['overview'] ?? '',
      rating: (json['rating'] ?? 0.0).toDouble(),
      posterPath: json['posterPath'] ?? '',
      genres: List<String>.from(json['genres'] ?? []),
      year: json['year'] ?? 0,
      isFavorite: json['isFavorite'] ?? false,
    );
  }
}
