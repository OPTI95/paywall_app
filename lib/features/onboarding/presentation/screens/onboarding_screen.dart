import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/onboarding_page_model.dart';
import '../bloc/onboarding_bloc.dart';
import '../widgets/onboarding_page_widget.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final PageController _pageController;

  static const _pages = [
    OnboardingPageModel(
      emoji: '🚀',
      title: 'Добро\nпожаловать',
      description: 'Откройте для себя возможности,\nкоторые изменят ваш день к лучшему.',
    ),
    OnboardingPageModel(
      emoji: '✨',
      title: 'Всё\nв одном',
      description: 'Умный контент, персонализированный\nпод ваши интересы и цели.',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OnboardingBloc(totalPages: _pages.length),
      child: BlocConsumer<OnboardingBloc, OnboardingState>(
        listener: (context, state) {
          if (state.isCompleted) {
            context.go(AppRoutes.paywall);
          } else {
            _pageController.animateToPage(
              state.currentPage,
              duration: const Duration(milliseconds: 350),
              curve: Curves.easeInOut,
            );
          }
        },
        builder: (context, state) {
          return Scaffold(
            body: SafeArea(
              child: Column(
                children: [
                  // Индикатор страниц
                  Padding(
                    padding: const EdgeInsets.only(top: 24, right: 24),
                    child: Align(
                      alignment: Alignment.topRight,
                      child: _PageIndicator(
                        count: _pages.length,
                        current: state.currentPage,
                      ),
                    ),
                  ),

                  // Контент страниц
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _pages.length,
                      itemBuilder: (_, index) => OnboardingPageWidget(
                        page: _pages[index],
                      ),
                    ),
                  ),

                  // Кнопка продолжить
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 0, 24, 40),
                    child: ElevatedButton(
                      onPressed: () =>
                          context.read<OnboardingBloc>().add(const OnboardingNextPage()),
                      child: Text(
                        state.isLastPage ? 'Начать' : 'Продолжить',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _PageIndicator extends StatelessWidget {
  final int count;
  final int current;

  const _PageIndicator({required this.count, required this.current});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(count, (index) {
        final isActive = index == current;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.only(left: 6),
          width: isActive ? 24 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: isActive ? AppTheme.primary : AppTheme.surfaceLight,
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}
