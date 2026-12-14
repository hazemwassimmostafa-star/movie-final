import '../../domain/entities/user_profile.dart';
import '../../domain/usecases/observe_profile.dart';
import '../../domain/usecases/update_profile.dart';

abstract interface class ProfileController {
  Stream<UserProfile> observeProfile();

  Future<void> updateProfile({
    required String name,
    required String phone,
    required int avatarIndex,
  });
}

class ProfileControllerImpl implements ProfileController {
  const ProfileControllerImpl(this._observeProfile, this._updateProfile);

  final ObserveProfile _observeProfile;
  final UpdateProfile _updateProfile;

  @override
  Stream<UserProfile> observeProfile() => _observeProfile();

  @override
  Future<void> updateProfile({
    required String name,
    required String phone,
    required int avatarIndex,
  }) {
    return _updateProfile(name: name, phone: phone, avatarIndex: avatarIndex);
  }
}
