import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/subscription_repository.dart';
import '../../domain/subscription_plan.dart';

part 'paywall_event.dart';
part 'paywall_state.dart';

class PaywallBloc extends Bloc<PaywallEvent, PaywallState> {
  final SubscriptionRepository _repository;

  PaywallBloc({required SubscriptionRepository repository})
      : _repository = repository,
        super(const PaywallState(selectedPlan: SubscriptionPlan.annual)) {
    on<PaywallPlanSelected>(_onPlanSelected);
    on<PaywallPurchaseRequested>(_onPurchaseRequested);
  }

  void _onPlanSelected(
    PaywallPlanSelected event,
    Emitter<PaywallState> emit,
  ) {
    emit(state.copyWith(selectedPlan: event.plan));
  }

  Future<void> _onPurchaseRequested(
    PaywallPurchaseRequested event,
    Emitter<PaywallState> emit,
  ) async {
    emit(state.copyWith(status: PaywallStatus.loading));
    try {
      await _repository.purchase(state.selectedPlan);
      emit(state.copyWith(status: PaywallStatus.purchased));
    } catch (e) {
      emit(state.copyWith(
        status: PaywallStatus.error,
        errorMessage: 'Ошибка при покупке. Попробуйте снова.',
      ));
    }
  }
}
