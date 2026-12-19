import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/constants.dart';
import '../models/movie.dart';
import 'prefs_provider.dart';

class FavoritesNotifier extends Notifier<List<Movie>> {
  @override
  List<Movie> build() {
    final raw = ref.read(sharedPreferencesProvider).getString(prefsFavoritesKey);
    if (raw == null) return [];
    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((item) => Movie.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  bool isFavorite(int movieId) => state.any((movie) => movie.id == movieId);

  Future<void> toggle(Movie movie) async {
    if (isFavorite(movie.id)) {
      state = state.where((item) => item.id != movie.id).toList();
    } else {
      state = [...state, movie];
    }
    await _save();
  }

  Future<void> _save() async {
    final encoded = jsonEncode(state.map((movie) => movie.toJson()).toList());
    await ref
        .read(sharedPreferencesProvider)
        .setString(prefsFavoritesKey, encoded);
  }
}

final favoritesProvider =
    NotifierProvider<FavoritesNotifier, List<Movie>>(FavoritesNotifier.new);
