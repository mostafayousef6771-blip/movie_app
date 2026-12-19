import 'package:dio/dio.dart';

import '../core/constants.dart';
import '../models/movies_page.dart';
import 'api_exception.dart';

class MovieService {
  MovieService(this._dio);

  final Dio _dio;

  Future<MoviesPage> getPopularMovies({required int page}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/movie/popular',
        queryParameters: {'api_key': tmdbApiKey, 'page': page},
      );
      return MoviesPage.fromJson(response.data!);
    } on DioException catch (error) {
      throw ApiException(_messageFor(error));
    }
  }

  String _messageFor(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionError:
        return 'No internet connection. Please check your network.';
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'The request timed out. Please try again.';
      case DioExceptionType.badResponse:
        final code = error.response?.statusCode;
        if (code == 401) {
          return 'Invalid API key. Check tmdbApiKey in constants.dart.';
        }
        return 'Server error ($code). Please try again later.';
      case DioExceptionType.cancel:
        return 'The request was cancelled.';
      default:
        return 'Something went wrong. Please try again.';
    }
  }
}

Dio createDio() {
  return Dio(
    BaseOptions(
      baseUrl: tmdbBaseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );
}
