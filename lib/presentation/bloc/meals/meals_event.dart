import 'package:equatable/equatable.dart';

abstract class MealsEvent extends Equatable {
  const MealsEvent();

  @override
  List<Object?> get props => [];
}

class LoadMealsByCategory extends MealsEvent {
  final String category;

  const LoadMealsByCategory(this.category);

  @override
  List<Object?> get props => [category];
}