import 'subscription_plan.dart';

class SubscriptionState {
  const SubscriptionState({
    required this.hasActiveSubscription,
    required this.selectedPlan,
    required this.activePlan,
    required this.isProcessingPurchase,
  });

  final bool hasActiveSubscription;
  final SubscriptionPlan selectedPlan;
  final SubscriptionPlan? activePlan;
  final bool isProcessingPurchase;

  static const _keepValue = Object();

  SubscriptionState copyWith({
    bool? hasActiveSubscription,
    SubscriptionPlan? selectedPlan,
    Object? activePlan = _keepValue,
    bool? isProcessingPurchase,
  }) {
    return SubscriptionState(
      hasActiveSubscription:
          hasActiveSubscription ?? this.hasActiveSubscription,
      selectedPlan: selectedPlan ?? this.selectedPlan,
      activePlan: activePlan == _keepValue
          ? this.activePlan
          : activePlan as SubscriptionPlan?,
      isProcessingPurchase: isProcessingPurchase ?? this.isProcessingPurchase,
    );
  }
}
