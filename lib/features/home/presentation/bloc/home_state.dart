part of 'home_bloc.dart';

enum HomeStatus { initial, loading, loaded, error }

class HomeState extends Equatable {
  final HomeStatus status;
  final List<ArticleModel> articles;
  final String? errorMessage;

  const HomeState({
    this.status = HomeStatus.initial,
    this.articles = const [],
    this.errorMessage,
  });

  HomeState copyWith({
    HomeStatus? status,
    List<ArticleModel>? articles,
    String? errorMessage,
  }) {
    return HomeState(
      status: status ?? this.status,
      articles: articles ?? this.articles,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, articles, errorMessage];
}
