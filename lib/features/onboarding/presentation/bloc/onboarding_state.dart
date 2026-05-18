part of 'onboarding_bloc.dart';

class OnboardingState extends Equatable {
  final int currentPage;
  final int totalPages;
  final bool isCompleted;

  const OnboardingState({
    required this.currentPage,
    required this.totalPages,
    this.isCompleted = false,
  });

  bool get isLastPage => currentPage == totalPages - 1;

  OnboardingState copyWith({
    int? currentPage,
    bool? isCompleted,
  }) {
    return OnboardingState(
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  @override
  List<Object?> get props => [currentPage, totalPages, isCompleted];
}
