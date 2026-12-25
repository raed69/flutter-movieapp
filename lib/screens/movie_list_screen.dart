import 'package:material_ui/material_ui.dart';

import '../models/movie.dart';
import '../services/movie_service.dart';

class MovieListScreen extends StatefulWidget {
  const MovieListScreen({super.key});

  @override
  State<MovieListScreen> createState() => _MovieListScreenState();
}

class _MovieListScreenState extends State<MovieListScreen> {
  final MovieService _service = MovieService();

  // Stored in a field so that build() does not start a new request each time.
  late Future<List<Movie>> _moviesFuture;

  @override
  void initState() {
    super.initState();
    _moviesFuture = _service.fetchMovies();
  }

  void _retry() {
    setState(() {
      _moviesFuture = _service.fetchMovies();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Movies')),
      body: FutureBuilder<List<Movie>>(
        future: _moviesFuture,
        builder: (context, snapshot) {
          // 1. Loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // 2. Error
          if (snapshot.hasError) {
            return _buildError(snapshot.error);
          }

          // 3. Success
          final movies = snapshot.data ?? [];
          return ListView.builder(
            itemCount: movies.length,
            itemBuilder: (context, index) => _buildMovieTile(movies[index]),
          );
        },
      ),
    );
  }

  Widget _buildError(Object? error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Error: $error', textAlign: TextAlign.center),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: _retry, child: const Text('Retry')),
          ],
        ),
      ),
    );
  }

  Widget _buildMovieTile(Movie movie) {
    return ListTile(
      leading: SizedBox(width: 50, child: _buildPoster(movie.poster)),
      title: Text(movie.title),
      subtitle: Text('${movie.genre} - ${movie.year}'),
    );
  }

  Widget _buildPoster(String url) {
    if (url.isEmpty) {
      return const Icon(Icons.movie);
    }
    return Image.network(
      url,
      // Called when the image cannot be loaded
      errorBuilder: (context, error, stackTrace) => const Icon(Icons.movie),
    );
  }
}
