import '../../../core/constants/storage_keys.dart';
import '../../../core/storage/key_value_storage.dart';
import '../domain/repositories/onboarding_repository.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  const OnboardingRepositoryImpl(this._storage);

  final KeyValueStorage _storage;

  @override
  Future<bool> isOnboardingCompleted() async {
    return _storage.getBool(StorageKeys.onboardingCompleted) ?? false;
  }

  @override
  Future<void> markOnboardingCompleted() {
    return _storage.setBool(StorageKeys.onboardingCompleted, true);
  }
}
