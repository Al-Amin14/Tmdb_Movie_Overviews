# TMDB Movie Overviews

A **Flutter** movie browser that uses [The Movie Database (TMDB)](https://www.themoviedb.org/) API. It shows trending, popular and top-rated movies in horizontal carousels, and a details page for each movie.

## Features

- **Trending Movies** carousel
- **Popular Movies** carousel
- **Top Rated** carousel
- Movie posters and backdrops loaded from the TMDB image CDN
- **Details page** with backdrop, poster, overview, rating and release date
- Logs TMDB API requests to the console (useful for debugging)

## Tech Stack

- Flutter / Dart (SDK >= 3.4.3)
- [`tmdb_api`](https://pub.dev/packages/tmdb_api): TMDB v3 API wrapper
- TMDB image CDN (`image.tmdb.org/t/p/w500`)

## Project Structure

```
lib/
├── main.dart               # App entry point
├── MyMovieHome.dart        # Home screen: loads trending, popular and top-rated movies
├── Movies_Sectoin.dart     # Horizontal movie carousel widget
└── discription_page.dart   # Movie details page
```

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install)
- An emulator or a physical device
- A TMDB account with an **API key** and a **Read Access Token**. Get them from [TMDB Settings → API](https://www.themoviedb.org/settings/api).

### Installation

```bash
git clone https://github.com/Al-Amin14/Tmdb_Movie_Overviews.git
cd Tmdb_Movie_Overviews
flutter pub get
```

### Add your TMDB credentials

In `lib/MyMovieHome.dart`, replace the values with your own:

```dart
final api_key = 'YOUR_TMDB_API_KEY';
final access_token = 'YOUR_TMDB_READ_ACCESS_TOKEN';
```

### Run

```bash
flutter run
```

## Credits

Movie data and images come from [TMDB](https://www.themoviedb.org/). This product uses the TMDB API but is not endorsed or certified by TMDB.
