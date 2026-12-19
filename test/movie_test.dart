import 'package:flutter_test/flutter_test.dart';
import 'package:movie_app/models/movie.dart';

void main() {
  test('Movie.fromJson parses TMDB json', () {
    final movie = Movie.fromJson({
      'id': 1,
      'title': 'Test Movie',
      'overview': 'A test',
      'poster_path': '/abc.jpg',
      'vote_average': 7,
      'release_date': '2024-01-01',
    });

    expect(movie.id, 1);
    expect(movie.title, 'Test Movie');
    expect(movie.voteAverage, 7.0);
    expect(movie.posterUrl, 'https://image.tmdb.org/t/p/w500/abc.jpg');
  });

  test('Movie.toJson and fromJson round trip', () {
    const movie = Movie(
      id: 2,
      title: 'Round',
      overview: '',
      posterPath: null,
      voteAverage: 5.5,
      releaseDate: '',
    );
    final copy = Movie.fromJson(movie.toJson());

    expect(copy.id, movie.id);
    expect(copy.posterUrl, isNull);
  });
}
