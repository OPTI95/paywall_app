abstract class AppConstants {
  // Storage keys
  static const String keyIsSubscribed = 'is_subscribed';
  static const String keySubscriptionPlan = 'subscription_plan';
  static const String keyOnboardingCompleted = 'onboarding_completed';

  // Subscription prices
  static const double monthlyPrice = 9.99;
  static const double annualPrice = 59.99;
  static const double annualMonthlyEquivalent = 4.99;

  // API (готово для будущего бэкенда)
  static const String baseUrl = 'https://api.example.com';
  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);
}
