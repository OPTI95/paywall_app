import 'package:equatable/equatable.dart';

class ArticleModel extends Equatable {
  final String id;
  final String emoji;
  final String title;
  final String subtitle;
  final String category;
  final int readMinutes;

  const ArticleModel({
    required this.id,
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.readMinutes,
  });

  @override
  List<Object?> get props => [id];
}
