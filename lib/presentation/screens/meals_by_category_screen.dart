import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../bloc/meals/meals_bloc.dart';
import '../bloc/meals/meals_event.dart';
import '../bloc/meals/meals_state.dart';
import '../widgets/meal_card.dart';
import '../widgets/loading_shimmer.dart';
import '../widgets/error_view.dart';

class MealsByCategoryScreen extends StatefulWidget {
  final String category;

  const MealsByCategoryScreen({
    super.key,
    required this.category,
  });

  @override
  State<MealsByCategoryScreen> createState() => _MealsByCategoryScreenState();
}

class _MealsByCategoryScreenState extends State<MealsByCategoryScreen> {
  @override
  void initState() {
    super.initState();
    // Trigger load when screen initializes
    context.read<MealsBloc>().add(LoadMealsByCategory(widget.category));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F6F6),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F6F6),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'Category: ${widget.category}',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            color: Colors.grey[300],
          ),
        ),
      ),
      body: BlocBuilder<MealsBloc, MealsState>(
        builder: (context, state) {
          if (state is MealsLoading) {
            return const MealGridShimmer();
          } else if (state is MealsLoaded) {
            return GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: state.meals.length,
              itemBuilder: (context, index) {
                final meal = state.meals[index];
                return MealCard(
                  meal: meal,
                  onTap: () {
                    context.push('/meal/${meal.idMeal}');
                  },
                );
              },
            );
          } else if (state is MealsEmpty) {
            return const EmptyView(
              message: 'No se encontraron recetas',
              subtitle: 'No hay recetas disponibles para esta categoría.',
            );
          } else if (state is MealsError) {
            return ErrorView(
              message: state.message,
              onRetry: () {
                context.read<MealsBloc>().add(LoadMealsByCategory(widget.category));
              },
            );
          }
          
          return const SizedBox.shrink();
        },
      ),
    );
  }
}