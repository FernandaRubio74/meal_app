import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../data/repositories/meal_repository.dart';
import '../../presentation/bloc/categories/categories_bloc.dart';
import '../../presentation/bloc/meals/meals_bloc.dart';
import '../../presentation/bloc/meal_detail/meal_detail_bloc.dart';
import '../../presentation/screens/categories_screen.dart';
import '../../presentation/screens/meals_by_category_screen.dart';
import '../../presentation/screens/meal_detail_screen.dart';

class AppRouter {
  final MealRepository mealRepository;

  AppRouter({required this.mealRepository});

  late final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) {
          return BlocProvider(
            create: (context) => CategoriesBloc(repository: mealRepository),
            child: const CategoriesScreen(),
          );
        },
      ),
      GoRoute(
        path: '/meals/:category',
        builder: (context, state) {
          final category = state.pathParameters['category']!;
          return BlocProvider(
            create: (context) => MealsBloc(repository: mealRepository),
            child: MealsByCategoryScreen(category: category),
          );
        },
      ),
      GoRoute(
        path: '/meal/:id',
        builder: (context, state) {
          final mealId = state.pathParameters['id']!;
          return BlocProvider(
            create: (context) => MealDetailBloc(repository: mealRepository),
            child: MealDetailScreen(mealId: mealId),
          );
        },
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              'Página no encontrada',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => context.go('/'),
              child: const Text('Volver al inicio'),
            ),
          ],
        ),
      ),
    ),
  );
}