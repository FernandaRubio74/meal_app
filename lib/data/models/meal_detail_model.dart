import '../../domain/entities/meal_detail.dart';

class MealDetailModel extends MealDetail {
  const MealDetailModel({
    required super.idMeal,
    required super.strMeal,
    required super.strCategory,
    required super.strArea,
    required super.strInstructions,
    required super.strMealThumb,
    required super.strTags,
    required super.strYoutube,
    required super.ingredients,
    required super.measures,
  });

  factory MealDetailModel.fromJson(Map<String, dynamic> json) {
    // Extract ingredients and measures
    List<String> ingredients = [];
    List<String> measures = [];

    for (int i = 1; i <= 20; i++) {
      final ingredient = json['strIngredient$i'];
      final measure = json['strMeasure$i'];

      if (ingredient != null && ingredient.toString().trim().isNotEmpty) {
        ingredients.add(ingredient.toString());
        measures.add(measure?.toString() ?? '');
      }
    }

    return MealDetailModel(
      idMeal: json['idMeal'] as String,
      strMeal: json['strMeal'] as String,
      strCategory: json['strCategory'] as String? ?? '',
      strArea: json['strArea'] as String? ?? '',
      strInstructions: json['strInstructions'] as String? ?? '',
      strMealThumb: json['strMealThumb'] as String,
      strTags: json['strTags'] as String? ?? '',
      strYoutube: json['strYoutube'] as String? ?? '',
      ingredients: ingredients,
      measures: measures,
    );
  }
}