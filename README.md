# Movie App

A Flutter app that shows popular movies from the [TMDB API](https://www.themoviedb.org/). Users log in, browse popular movies, open a details screen, and save favorites that stay on the device after the app is closed.

> This app is a movie catalog. It shows posters, ratings and overviews; it does not play movies.

## Screenshots

| Login | Home | Details | Favorites |
|---|---|---|---|
| ![Login](screenshots/login.png) | ![Home](screenshots/home.png) | ![Details](screenshots/details.png) | ![Favorites](screenshots/favorites.png) |

## Features

- **Login form** with validation (`Form`, `TextFormField`, `GlobalKey<FormState>`) and clear error messages
- **Route guard** with go_router `redirect`: Home cannot be opened before logging in
- **Popular movies grid** (`GridView`) with **pagination** (loads more on scroll) and **pull-to-refresh**
- **Loading, error and empty states**, with a **Retry** button; `DioException` is mapped to clear messages (no internet, timeout, server error)
- **Details screen** with data passed from the list
- **Favorites** saved with `shared_preferences` (still there after restarting the app)
- **Dark mode** toggle, also saved locally
- Colors and text styles live in `ThemeData`; the logo uses `Image.asset`

## Packages

| Package | Purpose |
|---|---|
| `flutter_riverpod` | State management |
| `go_router` | Navigation, passing data, route guard |
| `dio` | Networking (TMDB API) |
| `shared_preferences` | Local storage (login state, favorites, theme) |

## State management: Riverpod

I used **flutter_riverpod** (`Notifier` + `NotifierProvider`). The UI only watches providers; business logic lives in notifiers, and API calls live in a service class.

**How state flows:**

```
Widget  --ref.read(provider.notifier).method()-->  Notifier
Notifier --> MovieService (dio) / SharedPreferences
Notifier updates `state`  --> widgets using ref.watch rebuild
```

| Provider | What it holds |
|---|---|
| `moviesProvider` | Movies list, current page, loading / error / load-more state |
| `favoritesProvider` | Favorite movies, saved to `shared_preferences` |
| `authProvider` | Logged-in flag; the router listens to it for the route guard |
| `themeModeProvider` | Light / dark mode |
| `sharedPreferencesProvider` | The `SharedPreferences` instance (overridden in `main()`) |

## Project structure

```
lib/
  main.dart
  core/       constants (API urls, storage keys)
  models/     Movie, MoviesPage (fromJson / toJson)
  services/   MovieService (dio), ApiException
  providers/  Riverpod notifiers
  router/     go_router setup and redirect
  screens/    login, home, details, favorites
  widgets/    movie card, poster image, error view, empty view
  theme/      ThemeData (light and dark)
```

## Run the project

1. The project already includes a TMDB API key for testing. You can replace it with your own free key from https://www.themoviedb.org/settings/api (in `lib/core/constants.dart`, or with `--dart-define=TMDB_API_KEY=your_key`).
2. Install dependencies:
   ```
   flutter pub get
   ```
3. Run the app:
   ```
   flutter run
   ```

To build a release APK:

```
flutter build apk --release
```

The APK is attached to the repository's **Releases** page.

## Tests

```
flutter test
```
