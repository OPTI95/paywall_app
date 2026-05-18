import 'package:equatable/equatable.dart';

class OnboardingPageModel extends Equatable {
  final String emoji;
  final String title;
  final String description;

  const OnboardingPageModel({
    required this.emoji,
    required this.title,
    required this.description,
  });

  @override
  List<Object?> get props => [emoji, title, description];
}
