# Movies App

A small Flutter app that downloads a list of movies from a web API and shows it on one screen.
It was made for a school lab about `Future`, `async/await` and HTTP in Flutter.

## Features

- Shows a spinner while the movies are loading
- Shows an error message with a **Retry** button if the request fails
- Shows the poster, title, genres and year of each movie
- Shows a movie icon when a poster is not available

## Run the app

You need [Flutter](https://docs.flutter.dev/get-started) with Dart 3.14.4 or newer.

```bash
flutter pub get
flutter run -d chrome
```

## Run the tests

```bash
flutter test
```

The tests use a fake server answer, so they work without the internet.

## Project structure

```
lib/
  main.dart                        app entry point
  models/movie.dart                Movie class (fromJson / toJson)
  services/movie_service.dart      HTTP request
  screens/movie_list_screen.dart   movie list screen
```

## Data

The movies come from [erik-sytnyk/movies-list](https://github.com/erik-sytnyk/movies-list).
Some of its poster links no longer work, so those movies show an icon instead.
