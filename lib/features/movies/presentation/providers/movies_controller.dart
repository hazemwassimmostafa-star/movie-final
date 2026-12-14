import '../../domain/entities/movie.dart';
import '../../domain/entities/movie_list_query.dart';
import '../../domain/entities/movie_page.dart';
import '../../domain/usecases/get_movie_details.dart';
import '../../domain/usecases/get_movie_suggestions.dart';
import '../../domain/usecases/list_movies.dart';

abstract interface class MoviesController {
  Future<MoviePage> listMovies(MovieListQuery query);

  Future<Movie> getMovieDetails({
    required int movieId,
    bool withImages = true,
    bool withCast = true,
  });

  Future<List<Movie>> getMovieSuggestions(int movieId);
}

class MoviesControllerImpl implements MoviesController {
  const MoviesControllerImpl(
    this._listMovies,
    this._getMovieDetails,
    this._getMovieSuggestions,
  );

  final ListMovies _listMovies;
  final GetMovieDetails _getMovieDetails;
  final GetMovieSuggestions _getMovieSuggestions;

  @override
  Future<MoviePage> listMovies(MovieListQuery query) => _listMovies(query);

  @override
  Future<Movie> getMovieDetails({
    required int movieId,
    bool withImages = true,
    bool withCast = true,
  }) {
    return _getMovieDetails(
      movieId: movieId,
      withImages: withImages,
      withCast: withCast,
    );
  }

  @override
  Future<List<Movie>> getMovieSuggestions(int movieId) {
    return _getMovieSuggestions(movieId);
  }
}
