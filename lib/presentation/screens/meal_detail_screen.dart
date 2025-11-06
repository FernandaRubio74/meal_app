import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../bloc/meal_detail/meal_detail_bloc.dart';
import '../bloc/meal_detail/meal_detail_event.dart';
import '../bloc/meal_detail/meal_detail_state.dart';
import '../widgets/loading_shimmer.dart';
import '../widgets/error_view.dart';

class MealDetailScreen extends StatelessWidget {
  final String mealId;

  const MealDetailScreen({
    super.key,
    required this.mealId,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F6F6),
      body: BlocProvider(
        create: (context) => MealDetailBloc(
          repository: context.read(),
        )..add(LoadMealDetail(mealId)),
        child: BlocBuilder<MealDetailBloc, MealDetailState>(
          builder: (context, state) {
            if (state is MealDetailLoading) {
              return const DetailShimmer();
            } else if (state is MealDetailLoaded) {
              final meal = state.mealDetail;
              
              return CustomScrollView(
                slivers: [
                  // App Bar with Image
                  SliverAppBar(
                    expandedHeight: 300,
                    pinned: true,
                    backgroundColor: const Color(0xFFF8F6F6),
                    leading: Container(
                      margin: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.black87),
                        onPressed: () => context.pop(),
                      ),
                    ),
                    actions: [
                      Container(
                        margin: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.share, color: Colors.black87),
                          onPressed: () {
                            // Implement share functionality
                          },
                        ),
                      ),
                    ],
                    flexibleSpace: FlexibleSpaceBar(
                      background: CachedNetworkImage(
                        imageUrl: meal.strMealThumb,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(
                          color: Colors.grey[300],
                          child: const Center(
                            child: CircularProgressIndicator(),
                          ),
                        ),
                        errorWidget: (context, url, error) => Container(
                          color: Colors.grey[300],
                          child: const Icon(Icons.error),
                        ),
                      ),
                    ),
                  ),
                  
                  // Content
                  SliverList(
                    delegate: SliverChildListDelegate([
                      // Title
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(
                          meal.strMeal,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      
                      // Tags
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            if (meal.strCategory.isNotEmpty)
                              _buildChip(meal.strCategory),
                            if (meal.strArea.isNotEmpty)
                              _buildChip(meal.strArea),
                            if (meal.strTags.isNotEmpty)
                              ...meal.strTags.split(',').map((tag) => _buildChip(tag.trim())),
                          ],
                        ),
                      ),
                      
                      const SizedBox(height: 24),
                      
                      // Ingredients Section
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          'Ingredientes',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      
                      ...List.generate(meal.ingredients.length, (index) {
                        return _IngredientItem(
                          ingredient: meal.ingredients[index],
                          measure: meal.measures[index],
                        );
                      }),
                      
                      const SizedBox(height: 24),
                      
                      // Instructions Section
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          'Instrucciones',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      
                      ...meal.strInstructions
                          .split('\n')
                          .where((step) => step.trim().isNotEmpty)
                          .toList()
                          .asMap()
                          .entries
                          .map((entry) {
                        return _InstructionStep(
                          stepNumber: entry.key + 1,
                          instruction: entry.value.trim(),
                        );
                      }).toList(),
                      
                      const SizedBox(height: 100), // Space for FAB
                    ]),
                  ),
                ],
              );
            } else if (state is MealDetailError) {
              return ErrorView(
                message: state.message,
                onRetry: () {
                  context.read<MealDetailBloc>().add(LoadMealDetail(mealId));
                },
              );
            }
            
            return const SizedBox.shrink();
          },
        ),
      ),
      floatingActionButton: BlocBuilder<MealDetailBloc, MealDetailState>(
        builder: (context, state) {
          if (state is MealDetailLoaded) {
            return FloatingActionButton.extended(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Receta guardada'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              backgroundColor: const Color(0xFFEE6C2B),
              icon: const Icon(Icons.star, color: Colors.white),
              label: const Text(
                'Guardar',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF3EBE7),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _IngredientItem extends StatefulWidget {
  final String ingredient;
  final String measure;

  const _IngredientItem({
    required this.ingredient,
    required this.measure,
  });

  @override
  State<_IngredientItem> createState() => _IngredientItemState();
}

class _IngredientItemState extends State<_IngredientItem> {
  bool _isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Colors.grey[300]!,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          Checkbox(
            value: _isChecked,
            onChanged: (value) {
              setState(() {
                _isChecked = value ?? false;
              });
            },
            activeColor: const Color(0xFFEE6C2B),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              '${widget.measure} ${widget.ingredient}',
              style: TextStyle(
                fontSize: 16,
                decoration: _isChecked ? TextDecoration.lineThrough : null,
                color: _isChecked ? Colors.grey : Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InstructionStep extends StatelessWidget {
  final int stepNumber;
  final String instruction;

  const _InstructionStep({
    required this.stepNumber,
    required this.instruction,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: const Color(0xFFEE6C2B).withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                '$stepNumber',
                style: const TextStyle(
                  color: Color(0xFFEE6C2B),
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              instruction,
              style: const TextStyle(
                fontSize: 16,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}