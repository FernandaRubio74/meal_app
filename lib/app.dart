import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/routes/app_router.dart';
import 'core/theme/app_theme.dart';
import 'data/repositories/meal_repository.dart';

class MealFinderApp extends StatelessWidget {
  final MealRepository mealRepository;

  const MealFinderApp({
    super.key,
    required this.mealRepository,
  });

  @override
  Widget build(BuildContext context) {
    final appRouter = AppRouter(mealRepository: mealRepository);

    return RepositoryProvider.value(
      value: mealRepository,
      child: MaterialApp.router(
        title: 'Meal Finder',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.light,
        routerConfig: appRouter.router,
      ),
    );
  }
}