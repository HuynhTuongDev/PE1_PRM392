import 'package:flutter/material.dart';

class FilterProvider with ChangeNotifier {
  String _searchQuery = '';
  String? _selectedGenre;
  RangeValues _yearRange = const RangeValues(1970, 2025);
  double _minRating = 0;

  String get searchQuery => _searchQuery;
  String? get selectedGenre => _selectedGenre;
  RangeValues get yearRange => _yearRange;
  double get minRating => _minRating;

  void updateSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void updateGenre(String? genre) {
    _selectedGenre = genre;
    notifyListeners();
  }

  void updateYearRange(RangeValues range) {
    _yearRange = range;
    notifyListeners();
  }

  void updateMinRating(double rating) {
    _minRating = rating;
    notifyListeners();
  }

  void clearFilters() {
    _searchQuery = '';
    _selectedGenre = null;
    _yearRange = const RangeValues(1970, 2025);
    _minRating = 0;
    notifyListeners();
  }
}
