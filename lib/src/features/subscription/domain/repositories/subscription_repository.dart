import '../entities/subscription_plan.dart';

abstract interface class SubscriptionRepository {
  Future<SubscriptionPlan?> getActivePlan();

  Future<void> saveActivePlan(SubscriptionPlan plan);
}
