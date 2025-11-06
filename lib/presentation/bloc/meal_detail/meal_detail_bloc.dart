import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/meal_repository.dart';
import 'meal_detail_event.dart';
import 'meal_detail_state.dart';

class MealDetailBloc extends Bloc<MealDetailEvent, MealDetailState> {
  final MealRepository repository;

  MealDetailBloc({required this.repository}) : super(MealDetailInitial()) {
    on<LoadMealDetail>(_onLoadMealDetail);
  }

  Future<void> _onLoadMealDetail(
    LoadMealDetail event,
    Emitter<MealDetailState> emit,
  ) async {
    emit(MealDetailLoading());
    try {
      final mealDetail = await repository.getMealDetail(event.mealId);
      emit(MealDetailLoaded(mealDetail));
    } catch (e) {
      emit(MealDetailError('No se pudo cargar el detalle: ${e.toString()}'));
    }
  }
}