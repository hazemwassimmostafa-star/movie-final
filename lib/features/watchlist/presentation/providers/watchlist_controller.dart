import '../../../movies/domain/entities/movie.dart';
import '../../domain/usecases/observe_saved_movie.dart';
import '../../domain/usecases/observe_watchlist.dart';
import '../../domain/usecases/toggle_watchlist_movie.dart';

abstract interface class WatchlistController {
  Stream<List<Movie>> observeWatchlist();

  Stream<bool> observeSaved(int movieId);

  Future<bool> toggle(Movie movie);
}

class WatchlistControllerImpl implements WatchlistController {
  const WatchlistControllerImpl(
    this._observeWatchlist,
    this._observeSavedMovie,
    this._toggleWatchlistMovie,
  );

  final ObserveWatchlist _observeWatchlist;
  final ObserveSavedMovie _observeSavedMovie;
  final ToggleWatchlistMovie _toggleWatchlistMovie;

  @override
  Stream<List<Movie>> observeWatchlist() => _observeWatchlist();

  @override
  Stream<bool> observeSaved(int movieId) => _observeSavedMovie(movieId);

  @override
  Future<bool> toggle(Movie movie) => _toggleWatchlistMovie(movie);
}
