import '../domain/article_model.dart';

/// Репозиторий главного экрана.
/// Сейчас возвращает локальные данные — готов к подключению API через DioClient.
class HomeRepository {
  Future<List<ArticleModel>> getArticles() async {
    // Имитация сетевого запроса
    await Future.delayed(const Duration(milliseconds: 600));

    return const [
      ArticleModel(
        id: '1',
        emoji: '🧠',
        title: 'Как улучшить концентрацию',
        subtitle: 'Научно обоснованные методы для повышения фокуса и продуктивности.',
        category: 'Продуктивность',
        readMinutes: 5,
      ),
      ArticleModel(
        id: '2',
        emoji: '💪',
        title: 'Утренняя рутина чемпионов',
        subtitle: 'Привычки успешных людей, которые меняют жизнь с первых минут дня.',
        category: 'Здоровье',
        readMinutes: 7,
      ),
      ArticleModel(
        id: '3',
        emoji: '💡',
        title: 'Мышление роста',
        subtitle: 'Почему ваш настрой важнее способностей и как его изменить.',
        category: 'Психология',
        readMinutes: 6,
      ),
      ArticleModel(
        id: '4',
        emoji: '📊',
        title: 'Финансовая грамотность',
        subtitle: 'Базовые принципы управления деньгами, которые работают всегда.',
        category: 'Финансы',
        readMinutes: 8,
      ),
      ArticleModel(
        id: '5',
        emoji: '🎯',
        title: 'Метод постановки целей',
        subtitle: 'Как правильно формулировать и достигать амбициозных целей.',
        category: 'Продуктивность',
        readMinutes: 4,
      ),
      ArticleModel(
        id: '6',
        emoji: '😴',
        title: 'Наука о сне',
        subtitle: 'Всё что нужно знать о сне для максимального восстановления.',
        category: 'Здоровье',
        readMinutes: 9,
      ),
    ];
  }
}
