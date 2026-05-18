import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/home_repository.dart';
import '../../domain/article_model.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeRepository _repository;

  HomeBloc({required HomeRepository repository})
      : _repository = repository,
        super(const HomeState()) {
    on<HomeLoadArticles>(_onLoadArticles);
  }

  Future<void> _onLoadArticles(
    HomeLoadArticles event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(status: HomeStatus.loading));
    try {
      final articles = await _repository.getArticles();
      emit(state.copyWith(
        status: HomeStatus.loaded,
        articles: articles,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: HomeStatus.error,
        errorMessage: 'Не удалось загрузить контент',
      ));
    }
  }
}
