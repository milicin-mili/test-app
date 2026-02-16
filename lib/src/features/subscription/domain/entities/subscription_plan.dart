enum SubscriptionPlan {
  monthly(
    title: 'Month',
    priceLabel: '\$9.99',
    periodLabel: '/month',
    description: 'Flexible billing, cancel anytime.',
    discountLabel: null,
  ),
  yearly(
    title: 'Year',
    priceLabel: '\$59.99',
    periodLabel: '/year',
    description: 'Best value for long-term access.',
    discountLabel: 'Save 50%',
  );

  const SubscriptionPlan({
    required this.title,
    required this.priceLabel,
    required this.periodLabel,
    required this.description,
    required this.discountLabel,
  });

  final String title;
  final String priceLabel;
  final String periodLabel;
  final String description;
  final String? discountLabel;

  static SubscriptionPlan? fromStorageValue(String? value) {
    if (value == null) {
      return null;
    }

    for (final plan in SubscriptionPlan.values) {
      if (plan.name == value) {
        return plan;
      }
    }

    return null;
  }
}
