import '../../domain/entities/meal.dart';

class MealModel extends Meal {
  const MealModel({
    required super.strMeal,
    required super.strMealThumb,
    required super.idMeal,
  });

  factory MealModel.fromJson(Map<String, dynamic> json) {
    return MealModel(
      strMeal: json['strMeal'] as String,
      strMealThumb: json['strMealThumb'] as String,
      idMeal: json['idMeal'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'strMeal': strMeal,
      'strMealThumb': strMealThumb,
      'idMeal': idMeal,
    };
  }
}