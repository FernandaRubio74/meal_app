import '../datasources/meal_remote_datasource.dart';
import '../../domain/entities/category.dart';
import '../../domain/entities/meal.dart';
import '../../domain/entities/meal_detail.dart';

class MealRepository {
  final MealRemoteDataSource remoteDataSource;

  MealRepository({required this.remoteDataSource});

  Future<List<Category>> getCategories() async {
    return await remoteDataSource.getCategories();
  }

  Future<List<Meal>> getMealsByCategory(String category) async {
    return await remoteDataSource.getMealsByCategory(category);
  }

  Future<MealDetail> getMealDetail(String id) async {
    return await remoteDataSource.getMealDetail(id);
  }

  Future<List<Meal>> searchMeals(String query) async {
    return await remoteDataSource.searchMeals(query);
  }
}