part of 'paywall_bloc.dart';

abstract class PaywallEvent extends Equatable {
  const PaywallEvent();

  @override
  List<Object?> get props => [];
}

/// Пользователь выбрал тарифный план
class PaywallPlanSelected extends PaywallEvent {
  final SubscriptionPlan plan;
  const PaywallPlanSelected(this.plan);

  @override
  List<Object?> get props => [plan];
}

/// Нажата кнопка покупки
class PaywallPurchaseRequested extends PaywallEvent {
  const PaywallPurchaseRequested();
}
