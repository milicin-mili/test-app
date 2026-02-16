import '../../../core/constants/storage_keys.dart';
import '../../../core/storage/key_value_storage.dart';
import '../domain/entities/subscription_plan.dart';
import '../domain/repositories/subscription_repository.dart';

class SubscriptionRepositoryImpl implements SubscriptionRepository {
  const SubscriptionRepositoryImpl(this._storage);

  final KeyValueStorage _storage;

  @override
  Future<SubscriptionPlan?> getActivePlan() async {
    final storedValue = _storage.getString(StorageKeys.activeSubscriptionPlan);
    return SubscriptionPlan.fromStorageValue(storedValue);
  }

  @override
  Future<void> saveActivePlan(SubscriptionPlan plan) {
    return _storage.setString(StorageKeys.activeSubscriptionPlan, plan.name);
  }
}
