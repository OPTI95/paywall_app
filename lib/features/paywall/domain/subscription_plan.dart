import 'package:equatable/equatable.dart';
import '../../../core/constants/app_constants.dart';

enum SubscriptionType { monthly, annual }

class SubscriptionPlan extends Equatable {
  final SubscriptionType type;
  final String title;
  final double price;
  final String period;
  final String? badge;
  final String pricePerMonth;

  const SubscriptionPlan({
    required this.type,
    required this.title,
    required this.price,
    required this.period,
    required this.pricePerMonth,
    this.badge,
  });

  static const monthly = SubscriptionPlan(
    type: SubscriptionType.monthly,
    title: 'Месяц',
    price: AppConstants.monthlyPrice,
    period: 'в месяц',
    pricePerMonth: '${AppConstants.monthlyPrice}\$/мес',
  );

  static const annual = SubscriptionPlan(
    type: SubscriptionType.annual,
    title: 'Год',
    price: AppConstants.annualPrice,
    period: 'в год',
    badge: 'Скидка 50%',
    pricePerMonth: '${AppConstants.annualMonthlyEquivalent}\$/мес',
  );

  @override
  List<Object?> get props => [type, price];
}
