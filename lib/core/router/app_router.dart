import 'package:go_router/go_router.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../features/paywall/presentation/screens/paywall_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../constants/app_constants.dart';
import '../storage/local_storage.dart';

abstract class AppRoutes {
  static const String onboarding = '/onboarding';
  static const String paywall = '/paywall';
  static const String home = '/home';
}

class AppRouter {
  static GoRouter get router => GoRouter(
        initialLocation: _resolveInitialRoute(),
        routes: [
          GoRoute(
            path: AppRoutes.onboarding,
            builder: (context, state) => const OnboardingScreen(),
          ),
          GoRoute(
            path: AppRoutes.paywall,
            builder: (context, state) => const PaywallScreen(),
          ),
          GoRoute(
            path: AppRoutes.home,
            builder: (context, state) => const HomeScreen(),
          ),
        ],
      );

  static String _resolveInitialRoute() {
    final isSubscribed = LocalStorage.getBool(AppConstants.keyIsSubscribed);
    return isSubscribed ? AppRoutes.home : AppRoutes.onboarding;
  }
}
