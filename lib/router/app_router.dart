import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../models/movie.dart';
import '../providers/auth_provider.dart';
import '../screens/details_screen.dart';
import '../screens/favorites_screen.dart';
import '../screens/home_screen.dart';
import '../screens/login_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authChanges = ValueNotifier<bool>(ref.read(authProvider));
  ref.listen<bool>(authProvider, (_, next) => authChanges.value = next);
  ref.onDispose(authChanges.dispose);

  return GoRouter(
    initialLocation: '/',
    refreshListenable: authChanges,
    redirect: (context, state) {
      final isLoggedIn = ref.read(authProvider);
      final isOnLogin = state.matchedLocation == '/login';
      if (!isLoggedIn) return isOnLogin ? null : '/login';
      if (isOnLogin) return '/';
      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/favorites',
        builder: (context, state) => const FavoritesScreen(),
      ),
      GoRoute(
        path: '/movie/:id',
        // The movie is passed through `extra`; without it we go back home.
        redirect: (context, state) => state.extra is Movie ? null : '/',
        builder: (context, state) =>
            DetailsScreen(movie: state.extra! as Movie),
      ),
    ],
  );
});
