import 'package:flutter/material.dart';

class PosterImage extends StatelessWidget {
  const PosterImage({super.key, required this.url});

  final String? url;

  @override
  Widget build(BuildContext context) {
    final placeholderColor =
        Theme.of(context).colorScheme.surfaceContainerHighest;
    final placeholder = ColoredBox(
      color: placeholderColor,
      child: const Center(child: Icon(Icons.movie_outlined, size: 40)),
    );

    if (url == null) return placeholder;

    return Image.network(
      url!,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return ColoredBox(
          color: placeholderColor,
          child: const Center(child: CircularProgressIndicator()),
        );
      },
      errorBuilder: (context, error, stackTrace) => placeholder,
    );
  }
}
