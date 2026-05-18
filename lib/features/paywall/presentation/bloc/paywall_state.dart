part of 'paywall_bloc.dart';

enum PaywallStatus { initial, loading, purchased, error }

class PaywallState extends Equatable {
  final SubscriptionPlan selectedPlan;
  final PaywallStatus status;
  final String? errorMessage;

  const PaywallState({
    required this.selectedPlan,
    this.status = PaywallStatus.initial,
    this.errorMessage,
  });

  bool get isLoading => status == PaywallStatus.loading;
  bool get isPurchased => status == PaywallStatus.purchased;

  PaywallState copyWith({
    SubscriptionPlan? selectedPlan,
    PaywallStatus? status,
    String? errorMessage,
  }) {
    return PaywallState(
      selectedPlan: selectedPlan ?? this.selectedPlan,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [selectedPlan, status, errorMessage];
}
