import 'movie.dart';

class MoviesPage {
  const MoviesPage({
    required this.movies,
    required this.page,
    required this.totalPages,
  });

  final List<Movie> movies;
  final int page;
  final int totalPages;

  factory MoviesPage.fromJson(Map<String, dynamic> json) {
    final results = (json['results'] as List<dynamic>? ?? [])
        .map((item) => Movie.fromJson(item as Map<String, dynamic>))
        .toList();
    return MoviesPage(
      movies: results,
      page: json['page'] as int? ?? 1,
      totalPages: json['total_pages'] as int? ?? 1,
    );
  }
}
