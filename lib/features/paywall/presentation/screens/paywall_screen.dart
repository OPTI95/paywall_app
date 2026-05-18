import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../data/subscription_repository.dart';
import '../../domain/subscription_plan.dart';
import '../bloc/paywall_bloc.dart';
import '../widgets/subscription_card_widget.dart';

class PaywallScreen extends StatelessWidget {
  const PaywallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PaywallBloc(repository: SubscriptionRepository()),
      child: const _PaywallView(),
    );
  }
}

class _PaywallView extends StatelessWidget {
  const _PaywallView();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PaywallBloc, PaywallState>(
      listener: (context, state) {
        if (state.isPurchased) {
          context.go(AppRoutes.home);
        }
        if (state.status == PaywallStatus.error) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage ?? 'Ошибка'),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 24),

                  // Заголовок
                  Center(
                    child: Column(
                      children: [
                        Container(
                          width: 72,
                          height: 72,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [AppTheme.primary, AppTheme.accent],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Icon(
                            Icons.auto_awesome,
                            color: Colors.white,
                            size: 36,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          'Premium доступ',
                          style: Theme.of(context).textTheme.displayMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Разблокируй весь контент\nбез ограничений',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Фичи
                  ...[
                    ('✅', 'Неограниченный доступ к контенту'),
                    ('✅', 'Без рекламы'),
                    ('✅', 'Офлайн-режим'),
                    ('✅', 'Приоритетная поддержка'),
                  ].map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        children: [
                          Text(item.$1, style: const TextStyle(fontSize: 16)),
                          const SizedBox(width: 12),
                          Text(
                            item.$2,
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  color: AppTheme.textPrimary,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Карточки тарифов
                  SubscriptionCardWidget(
                    plan: SubscriptionPlan.annual,
                    isSelected:
                        state.selectedPlan.type == SubscriptionType.annual,
                    onTap: () => context.read<PaywallBloc>().add(
                          const PaywallPlanSelected(SubscriptionPlan.annual),
                        ),
                  ),
                  const SizedBox(height: 12),
                  SubscriptionCardWidget(
                    plan: SubscriptionPlan.monthly,
                    isSelected:
                        state.selectedPlan.type == SubscriptionType.monthly,
                    onTap: () => context.read<PaywallBloc>().add(
                          const PaywallPlanSelected(SubscriptionPlan.monthly),
                        ),
                  ),

                  const Spacer(),

                  // Кнопка покупки
                  ElevatedButton(
                    onPressed: state.isLoading
                        ? null
                        : () => context
                            .read<PaywallBloc>()
                            .add(const PaywallPurchaseRequested()),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primary,
                      disabledBackgroundColor: AppTheme.primaryDark,
                    ),
                    child: state.isLoading
                        ? const SizedBox(
                            height: 24,
                            width: 24,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.5,
                              color: Colors.white,
                            ),
                          )
                        : const Text('Продолжить'),
                  ),

                  const SizedBox(height: 12),
                  Center(
                    child: Text(
                      'Отменить можно в любое время',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontSize: 12,
                          ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
