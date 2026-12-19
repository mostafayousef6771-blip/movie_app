import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/movie.dart';
import '../services/api_exception.dart';
import '../services/movie_service.dart';

final dioProvider = Provider<Dio>((ref) => createDio());

final movieServiceProvider = Provider<MovieService>(
  (ref) => MovieService(ref.watch(dioProvider)),
);

class MoviesState {
  const MoviesState({
    this.movies = const [],
    this.page = 0,
    this.totalPages = 1,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.error,
    this.loadMoreError,
  });

  final List<Movie> movies;
  final int page;
  final int totalPages;
  final bool isLoading;
  final bool isLoadingMore;
  final String? error;
  final String? loadMoreError;

  bool get hasMore => page < totalPages;

  MoviesState copyWith({
    List<Movie>? movies,
    int? page,
    int? totalPages,
    bool? isLoading,
    bool? isLoadingMore,
    String? error,
    String? loadMoreError,
    bool clearError = false,
    bool clearLoadMoreError = false,
  }) {
    return MoviesState(
      movies: movies ?? this.movies,
      page: page ?? this.page,
      totalPages: totalPages ?? this.totalPages,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: clearError ? null : (error ?? this.error),
      loadMoreError:
          clearLoadMoreError ? null : (loadMoreError ?? this.loadMoreError),
    );
  }
}

class MoviesNotifier extends Notifier<MoviesState> {
  @override
  MoviesState build() {
    Future.microtask(loadFirstPage);
    return const MoviesState(isLoading: true);
  }

  Future<void> loadFirstPage() async {
    state = const MoviesState(isLoading: true);
    try {
      final result =
          await ref.read(movieServiceProvider).getPopularMovies(page: 1);
      state = MoviesState(
        movies: result.movies,
        page: result.page,
        totalPages: result.totalPages,
      );
    } on ApiException catch (error) {
      state = MoviesState(error: error.message);
    }
  }

  Future<void> loadMore() async {
    if (state.isLoading || state.isLoadingMore || !state.hasMore) return;
    state = state.copyWith(isLoadingMore: true, clearLoadMoreError: true);
    try {
      final result = await ref
          .read(movieServiceProvider)
          .getPopularMovies(page: state.page + 1);
      state = state.copyWith(
        movies: [...state.movies, ...result.movies],
        page: result.page,
        totalPages: result.totalPages,
        isLoadingMore: false,
      );
    } on ApiException catch (error) {
      state = state.copyWith(
        isLoadingMore: false,
        loadMoreError: error.message,
      );
    }
  }
}

final moviesProvider =
    NotifierProvider<MoviesNotifier, MoviesState>(MoviesNotifier.new);
