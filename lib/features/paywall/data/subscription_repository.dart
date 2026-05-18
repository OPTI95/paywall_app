import '../../../core/constants/app_constants.dart';
import '../../../core/storage/local_storage.dart';
import '../domain/subscription_plan.dart';

class SubscriptionRepository {
  /// Эмулирует покупку подписки и сохраняет статус
  Future<void> purchase(SubscriptionPlan plan) async {
    // Имитируем задержку сети
    await Future.delayed(const Duration(milliseconds: 800));

    await LocalStorage.setBool(AppConstants.keyIsSubscribed, true);
    await LocalStorage.setString(
      AppConstants.keySubscriptionPlan,
      plan.type.name,
    );
  }

  bool get isSubscribed =>
      LocalStorage.getBool(AppConstants.keyIsSubscribed);

  SubscriptionType? get currentPlan {
    final raw = LocalStorage.getString(AppConstants.keySubscriptionPlan);
    if (raw == null) return null;
    return SubscriptionType.values.firstWhere(
      (t) => t.name == raw,
      orElse: () => SubscriptionType.monthly,
    );
  }
}
