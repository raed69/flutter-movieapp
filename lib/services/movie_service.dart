import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/movie.dart';

class MovieService {
  static const String apiUrl =
      'https://raw.githubusercontent.com/erik-sytnyk/movies-list/master/db.json';

  Future<List<Movie>> fetchMovies() async {
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode != 200) {
      throw Exception('Failed to load movies (code ${response.statusCode})');
    }

    // The list is inside the "movies" key, and each item becomes a Movie.
    final json = jsonDecode(response.body) as Map<String, dynamic>;
    final data = json['movies'] as List<dynamic>;
    return data
        .map((item) => Movie.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
