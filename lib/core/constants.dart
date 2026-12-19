```dart
/// Get a free key from https://www.themoviedb.org/settings/api
/// You can also pass it when running:
/// flutter run --dart-define=TMDB_API_KEY=your_key
const String tmdbApiKey = String.fromEnvironment(
  'TMDB_API_KEY',
  defaultValue: '6c2f3de2f79bea981d5f9335b79b8160',
);

const String tmdbBaseUrl = 'https://api.themoviedb.org/3';
const String tmdbImageBaseUrl = 'https://image.tmdb.org/t/p/w500';

const String prefsLoggedInKey = 'logged_in';
const String prefsFavoritesKey = 'favorites';
const String prefsDarkModeKey = 'dark_mode';
```

