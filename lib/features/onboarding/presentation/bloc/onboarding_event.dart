part of 'onboarding_bloc.dart';

abstract class OnboardingEvent extends Equatable {
  const OnboardingEvent();

  @override
  List<Object?> get props => [];
}

/// Переход к следующей странице онбординга
class OnboardingNextPage extends OnboardingEvent {
  const OnboardingNextPage();
}

/// Пользователь завершил онбординг
class OnboardingCompleted extends OnboardingEvent {
  const OnboardingCompleted();
}
