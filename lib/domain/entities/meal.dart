import 'package:equatable/equatable.dart';

class Meal extends Equatable {
  final String strMeal;
  final String strMealThumb;
  final String idMeal;

  const Meal({
    required this.strMeal,
    required this.strMealThumb,
    required this.idMeal,
  });

  @override
  List<Object?> get props => [strMeal, strMealThumb, idMeal];
}