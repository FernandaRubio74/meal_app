import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/meal_repository.dart';
import 'meals_event.dart';
import 'meals_state.dart';

class MealsBloc extends Bloc<MealsEvent, MealsState> {
  final MealRepository repository;

  MealsBloc({required this.repository}) : super(MealsInitial()) {
    on<LoadMealsByCategory>(_onLoadMealsByCategory);
  }

  Future<void> _onLoadMealsByCategory(
    LoadMealsByCategory event,
    Emitter<MealsState> emit,
  ) async {
    emit(MealsLoading());
    try {
      final meals = await repository.getMealsByCategory(event.category);
      
      if (meals.isEmpty) {
        emit(MealsEmpty(event.category));
      } else {
        emit(MealsLoaded(meals: meals, category: event.category));
      }
    } catch (e) {
      emit(MealsError('No se pudieron cargar las recetas: ${e.toString()}'));
    }
  }
}