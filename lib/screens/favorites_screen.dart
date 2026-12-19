import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/favorites_provider.dart';
import '../widgets/empty_view.dart';
import '../widgets/poster_image.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoritesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: favorites.isEmpty
          ? const EmptyView(
              icon: Icons.favorite_border,
              message: 'No favorites yet.\nTap the heart on a movie to save it.',
            )
          : ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final movie = favorites[index];
                return ListTile(
                  leading: SizedBox(
                    width: 48,
                    height: 72,
                    child: PosterImage(url: movie.posterUrl),
                  ),
                  title: Text(movie.title),
                  subtitle: Text('Rating: ${movie.voteAverage.toStringAsFixed(1)}'),
                  trailing: IconButton(
                    tooltip: 'Remove',
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () =>
                        ref.read(favoritesProvider.notifier).toggle(movie),
                  ),
                  onTap: () => context.push('/movie/${movie.id}', extra: movie),
                );
              },
            ),
    );
  }
}
