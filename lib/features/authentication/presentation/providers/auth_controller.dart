import '../../domain/entities/auth_user.dart';
import '../../domain/usecases/email_login.dart';
import '../../domain/usecases/google_login.dart';
import '../../domain/usecases/observe_auth_state.dart';
import '../../domain/usecases/register_user.dart';
import '../../domain/usecases/send_password_reset.dart';
import '../../domain/usecases/sign_out.dart';

class AuthController {
  const AuthController({
    required EmailLogin login,
    required GoogleLogin googleLogin,
    required RegisterUser register,
    required ObserveAuthState observeAuthState,
    required SendPasswordReset sendPasswordReset,
    required SignOut signOut,
  }) : _login = login,
       _googleLogin = googleLogin,
       _register = register,
       _observeAuthState = observeAuthState,
       _sendPasswordReset = sendPasswordReset,
       _signOut = signOut;

  final EmailLogin _login;
  final GoogleLogin _googleLogin;
  final RegisterUser _register;
  final ObserveAuthState _observeAuthState;
  final SendPasswordReset _sendPasswordReset;
  final SignOut _signOut;

  Stream<AuthUser?> authStateChanges() => _observeAuthState();

  Future<AuthUser> login({required String email, required String password}) {
    return _login(email: email, password: password);
  }

  Future<AuthUser> loginWithGoogle() => _googleLogin();

  Future<void> sendPasswordResetEmail(String email) {
    return _sendPasswordReset(email);
  }

  Future<void> signOut() => _signOut();

  Future<AuthUser> register({
    required String name,
    required String email,
    required String password,
    required String phone,
    required int avatarIndex,
  }) {
    return _register(
      name: name,
      email: email,
      password: password,
      phone: phone,
      avatarIndex: avatarIndex,
    );
  }
}
