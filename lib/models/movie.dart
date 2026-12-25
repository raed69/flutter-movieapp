class Movie {
  final int id;
  final String title;
  final int year;
  final String genre;
  final String poster;

  const Movie({
    required this.id,
    required this.title,
    required this.year,
    required this.genre,
    required this.poster,
  });

  // JSON map -> Movie object
  // The API sends the year as text and the genres as a list.
  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'] as int,
      title: json['title'] as String,
      year: int.parse(json['year'] as String),
      genre: (json['genres'] as List<dynamic>).join(', '),
      poster: json['posterUrl'] as String,
    );
  }

  // Movie object -> JSON map (same format as the API)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'year': year.toString(),
      'genres': genre.split(', '),
      'posterUrl': poster,
    };
  }
}
