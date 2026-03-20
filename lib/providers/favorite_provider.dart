import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class FavoriteProvider with ChangeNotifier {
  Set<int> _favoriteIds = {};
  static const String _key = 'favorites';

  Set<int> get favoriteIds => _favoriteIds;

  FavoriteProvider() {
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final String? favoritesJson = prefs.getString(_key);
    if (favoritesJson != null) {
      final List<dynamic> ids = json.decode(favoritesJson);
      _favoriteIds = Set<int>.from(ids);
      notifyListeners();
    }
  }

  Future<void> _saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, json.encode(_favoriteIds.toList()));
  }

  void toggleFavorite(int movieId) {
    if (_favoriteIds.contains(movieId)) {
      _favoriteIds.remove(movieId);
    } else {
      _favoriteIds.add(movieId);
    }
    _saveFavorites();
    notifyListeners();
  }

  bool isFavorite(int movieId) => _favoriteIds.contains(movieId);
  
  Future<void> refresh() async {
    await _loadFavorites();
  }
}
