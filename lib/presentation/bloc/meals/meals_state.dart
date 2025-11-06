import 'package:equatable/equatable.dart';
import '../../../domain/entities/meal.dart';

abstract class MealsState extends Equatable {
  const MealsState();

  @override
  List<Object?> get props => [];
}

class MealsInitial extends MealsState {}

class MealsLoading extends MealsState {}

class MealsLoaded extends MealsState {
  final List<Meal> meals;
  final String category;

  const MealsLoaded({
    required this.meals,
    required this.category,
  });

  @override
  List<Object?> get props => [meals, category];
}

class MealsEmpty extends MealsState {
  final String category;

  const MealsEmpty(this.category);

  @override
  List<Object?> get props => [category];
}

class MealsError extends MealsState {
  final String message;

  const MealsError(this.message);

  @override
  List<Object?> get props => [message];
}