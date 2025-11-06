import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/meal_repository.dart';
import 'categories_event.dart';
import 'categories_state.dart';

class CategoriesBloc extends Bloc<CategoriesEvent, CategoriesState> {
  final MealRepository repository;

  CategoriesBloc({required this.repository}) : super(CategoriesInitial()) {
    on<LoadCategories>(_onLoadCategories);
    on<SearchCategories>(_onSearchCategories);
  }

  Future<void> _onLoadCategories(
    LoadCategories event,
    Emitter<CategoriesState> emit,
  ) async {
    emit(CategoriesLoading());
    try {
      final categories = await repository.getCategories();
      emit(CategoriesLoaded(
        categories: categories,
        filteredCategories: categories,
      ));
    } catch (e) {
      emit(CategoriesError('No se pudieron cargar las categorías: ${e.toString()}'));
    }
  }

  Future<void> _onSearchCategories(
    SearchCategories event,
    Emitter<CategoriesState> emit,
  ) async {
    if (state is CategoriesLoaded) {
      final currentState = state as CategoriesLoaded;
      
      if (event.query.isEmpty) {
        emit(currentState.copyWith(filteredCategories: currentState.categories));
      } else {
        final filtered = currentState.categories
            .where((category) => category.strCategory
                .toLowerCase()
                .contains(event.query.toLowerCase()))
            .toList();
        emit(currentState.copyWith(filteredCategories: filtered));
      }
    }
  }
}