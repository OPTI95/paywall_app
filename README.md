# PayWall App

Flutter-приложение с онбордингом, paywall и сохранением состояния подписки.

---

## Архитектура

Приложение построено на **Feature-first Clean Architecture** в облегчённом варианте, соответствующем масштабу задачи.

### Принципы

- **Feature-first** — код группируется по фичам, а не по типам файлов. Каждая фича самодостаточна и может развиваться независимо.
- **Слои внутри фичи** — `domain` → `data` → `presentation`. Зависимости направлены только вниз: presentation знает о data и domain, data знает о domain, domain ни о чём не знает.
- **BLoC** — единственный способ управления состоянием. UI только читает состояния и отправляет события, никакой бизнес-логики во виджетах.
- **go_router** — декларативная навигация. Начальный маршрут определяется один раз при старте на основе `SharedPreferences`, без редиректов в рантайме.

### Почему нет `data/` у онбординга

Онбординг — это чисто презентационная фича. Контент страниц статичен и живёт прямо в экране. Добавлять репозиторий ради константного списка из двух объектов — избыточно. Если завтра страницы начнут приходить с сервера, `data/` появится естественно.

---

## Стек

| Слой | Библиотека |
|---|---|
| State management | `flutter_bloc` + `equatable` |
| Navigation | `go_router` |
| Network | `dio` + `pretty_dio_logger` |
| Local storage | `shared_preferences` |

---

## Структура проекта

```
lib/
├── main.dart                          # Точка входа, инициализация
│
├── core/                              # Общие модули (не привязаны к фиче)
│   ├── constants/app_constants.dart   # Ключи хранилища, цены, URL, таймауты
│   ├── network/dio_client.dart        # Синглтон Dio + PrettyDioLogger
│   ├── router/app_router.dart         # go_router: маршруты + начальный роут
│   ├── storage/local_storage.dart     # Обёртка над SharedPreferences
│   └── theme/app_theme.dart           # Тёмная тема, цвета, типографика
│
└── features/
    ├── onboarding/                    # domain + presentation (без data)
    │   ├── domain/
    │   │   └── onboarding_page_model.dart
    │   └── presentation/
    │       ├── bloc/                  # OnboardingBloc / Event / State
    │       ├── screens/onboarding_screen.dart
    │       └── widgets/onboarding_page_widget.dart
    │
    ├── paywall/                       # domain + data + presentation
    │   ├── domain/
    │   │   └── subscription_plan.dart
    │   ├── data/
    │   │   └── subscription_repository.dart   # Эмуляция покупки + запись в storage
    │   └── presentation/
    │       ├── bloc/                  # PaywallBloc / Event / State
    │       ├── screens/paywall_screen.dart
    │       └── widgets/subscription_card_widget.dart
    │
    └── home/                          # domain + data + presentation
        ├── domain/
        │   └── article_model.dart
        ├── data/
        │   └── home_repository.dart   # Локальные данные, готов к API
        └── presentation/
            ├── bloc/                  # HomeBloc / Event / State
            ├── screens/home_screen.dart
            └── widgets/article_card_widget.dart
```

### Поток данных

```
UI (Widget)
  └─▶ add(Event)
        └─▶ Bloc
              ├─▶ Repository (data layer)
              │     └─▶ DioClient / LocalStorage
              └─▶ emit(State)
                    └─▶ BlocBuilder rebuilds UI
```

### Навигация при запуске

```
main() → LocalStorage.init()
  └─▶ isSubscribed?
        ├── true  → /home
        └── false → /onboarding → /paywall → /home
```

---

## Запуск

```bash
flutter pub get
flutter run
```

---

## Что улучшил бы при большем времени

### 1. GetIt / Injectable вместо ручного создания зависимостей
Сейчас репозитории создаются прямо в `BlocProvider.create(...)`. При росте фич это приводит к дублированию и сложности тестирования. `get_it` + `injectable` дают нормальный DI-граф с одним местом регистрации.

### 2. Абстракции для репозиториев
Сейчас BLoC напрямую зависит от конкретного класса (`SubscriptionRepository`). Правильнее ввести абстрактный интерфейс (`ISubscriptionRepository`), чтобы BLoC зависел от контракта, а не от реализации. Это сразу даёт лёгкое мокирование в тестах.

### 3. Unit и BLoC-тесты
Зависимость `bloc_test` уже добавлена в `pubspec.yaml`. Нужно покрыть: `PaywallBloc` (выбор плана, успешная покупка, ошибка), `OnboardingBloc` (переходы страниц, завершение), `HomeBloc` (загрузка, ошибка, retry).

### 4. Обработка ошибок через Either / Result
Сейчас репозитории могут кидать исключения, которые ловятся в `try/catch` внутри BLoC. Лучше обернуть результаты в `Either<Failure, T>` (пакет `dartz` или самописный `Result`), чтобы контракт был явным на уровне типов.

### 5. Реальный биллинг
Подключить `purchases_flutter` (RevenueCat) или `in_app_purchase`. `SubscriptionRepository` уже изолирован — замена внутренности не затронет BLoC и UI.

### 6. Локализация
Вынести все строки в `AppLocalizations` (`flutter_localizations`). Сейчас строки хардкодом — при добавлении второго языка придётся искать по всему проекту.

### 7. Splash Screen + анимации переходов
Нативный сплэш через `flutter_native_splash` и кастомные page transitions в `go_router` (сейчас используются дефолтные).
