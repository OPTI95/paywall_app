part of 'home_bloc.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

/// Загрузить статьи
class HomeLoadArticles extends HomeEvent {
  const HomeLoadArticles();
}
