import '../../core/network/yts_api_client.dart';
import '../../features/authentication/data/datasources/firebase_auth_data_source.dart';
import '../../features/authentication/data/datasources/firestore_user_data_source.dart';
import '../../features/authentication/data/repositories/auth_repository_impl.dart';
import '../../features/authentication/domain/usecases/email_login.dart';
import '../../features/authentication/domain/usecases/google_login.dart';
import '../../features/authentication/domain/usecases/observe_auth_state.dart';
import '../../features/authentication/domain/usecases/register_user.dart';
import '../../features/authentication/domain/usecases/send_password_reset.dart';
import '../../features/authentication/domain/usecases/sign_out.dart';
import '../../features/authentication/presentation/providers/auth_controller.dart';
import '../../features/movies/data/datasources/yts_movies_remote_data_source.dart';
import '../../features/movies/data/repositories/movies_repository_impl.dart';
import '../../features/movies/domain/usecases/get_movie_details.dart';
import '../../features/movies/domain/usecases/get_movie_suggestions.dart';
import '../../features/movies/domain/usecases/list_movies.dart';
import '../../features/movies/presentation/providers/movies_controller.dart';
import '../../features/profile/data/datasources/firebase_profile_data_source.dart';
import '../../features/profile/data/repositories/profile_repository_impl.dart';
import '../../features/profile/domain/usecases/observe_profile.dart';
import '../../features/profile/domain/usecases/update_profile.dart';
import '../../features/profile/presentation/providers/profile_controller.dart';
import '../../features/watchlist/data/datasources/firestore_watchlist_data_source.dart';
import '../../features/watchlist/data/repositories/watchlist_repository_impl.dart';
import '../../features/watchlist/domain/usecases/observe_saved_movie.dart';
import '../../features/watchlist/domain/usecases/observe_watchlist.dart';
import '../../features/watchlist/domain/usecases/toggle_watchlist_movie.dart';
import '../../features/watchlist/presentation/providers/watchlist_controller.dart';

/// Application composition root.
///
/// Concrete data implementations are assembled here so feature presentation
/// code depends only on controllers and domain use cases. Each controller is a
/// single shared instance, preserving the application's previous lifecycle.
abstract final class AppDependencies {
  static final AuthController authController = _buildAuthController();
  static final MoviesController moviesController = _buildMoviesController();
  static final ProfileController profileController = _buildProfileController();
  static final WatchlistController watchlistController =
      _buildWatchlistController();

  static AuthController _buildAuthController() {
    final repository = AuthRepositoryImpl(
      FirebaseAuthDataSourceImpl(),
      FirestoreUserDataSourceImpl(),
    );
    return AuthController(
      login: EmailLogin(repository),
      googleLogin: GoogleLogin(repository),
      register: RegisterUser(repository),
      observeAuthState: ObserveAuthState(repository),
      sendPasswordReset: SendPasswordReset(repository),
      signOut: SignOut(repository),
    );
  }

  static MoviesController _buildMoviesController() {
    final repository = MoviesRepositoryImpl(
      YtsMoviesRemoteDataSourceImpl(DioYtsApiClient()),
    );
    return MoviesControllerImpl(
      ListMovies(repository),
      GetMovieDetails(repository),
      GetMovieSuggestions(repository),
    );
  }

  static ProfileController _buildProfileController() {
    final repository = ProfileRepositoryImpl(FirebaseProfileDataSourceImpl());
    return ProfileControllerImpl(
      ObserveProfile(repository),
      UpdateProfile(repository),
    );
  }

  static WatchlistController _buildWatchlistController() {
    final repository = WatchlistRepositoryImpl(
      FirestoreWatchlistDataSourceImpl(),
    );
    return WatchlistControllerImpl(
      ObserveWatchlist(repository),
      ObserveSavedMovie(repository),
      ToggleWatchlistMovie(repository),
    );
  }
}
