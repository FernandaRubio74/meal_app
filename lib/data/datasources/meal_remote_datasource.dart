import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:meal_app/data/models/category_meal.dart';

import '../models/meal_model.dart';
import '../models/meal_detail_model.dart';

class MealRemoteDataSource {
  final Dio dio;

  MealRemoteDataSource({required this.dio});

  // Helper method to build URL with CORS proxy for web
  String _buildUrl(String endpoint, [Map<String, dynamic>? queryParams]) {
    const baseUrl = 'https://www.themealdb.com/api/json/v1/1';
    String fullUrl = '$baseUrl$endpoint';
    
    if (queryParams != null && queryParams.isNotEmpty) {
      final query = queryParams.entries
          .map((e) => '${e.key}=${Uri.encodeComponent(e.value.toString())}')
          .join('&');
      fullUrl += '?$query';
    }

    if (kIsWeb) {
      // Use allOrigins proxy for web
      return 'https://api.allorigins.win/raw?url=${Uri.encodeComponent(fullUrl)}';
    }
    
    return fullUrl;
  }

  Future<List<CategoryModel>> getCategories() async {
    try {
      final url = _buildUrl('/categories.php');
      print('Fetching categories from: $url');
      
      final response = await dio.get(url);
      
      if (response.statusCode == 200) {
        final data = response.data;
        final List categories = data['categories'] ?? [];
        return categories.map((cat) => CategoryModel.fromJson(cat)).toList();
      } else {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          message: 'Failed to load categories',
        );
      }
    } catch (e) {
      print('Error fetching categories: $e');
      rethrow;
    }
  }

  Future<List<MealModel>> getMealsByCategory(String category) async {
    try {
      final url = _buildUrl('/filter.php', {'c': category});
      print('Fetching meals from: $url');
      
      final response = await dio.get(url);

      if (response.statusCode == 200) {
        final data = response.data;
        final List? meals = data['meals'];
        if (meals == null || meals.isEmpty) {
          return [];
        }
        return meals.map((meal) => MealModel.fromJson(meal)).toList();
      } else {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          message: 'Failed to load meals',
        );
      }
    } catch (e) {
      print('Error fetching meals: $e');
      rethrow;
    }
  }

  Future<MealDetailModel> getMealDetail(String id) async {
    try {
      final url = _buildUrl('/lookup.php', {'i': id});
      print('Fetching meal detail from: $url');
      
      final response = await dio.get(url);

      if (response.statusCode == 200) {
        final data = response.data;
        final List? meals = data['meals'];
        if (meals == null || meals.isEmpty) {
          throw Exception('Meal not found');
        }
        return MealDetailModel.fromJson(meals[0]);
      } else {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          message: 'Failed to load meal detail',
        );
      }
    } catch (e) {
      print('Error fetching meal detail: $e');
      rethrow;
    }
  }

  Future<List<MealModel>> searchMeals(String query) async {
    try {
      final url = _buildUrl('/search.php', {'s': query});
      print('Searching meals from: $url');
      
      final response = await dio.get(url);

      if (response.statusCode == 200) {
        final data = response.data;
        final List? meals = data['meals'];
        if (meals == null || meals.isEmpty) {
          return [];
        }
        return meals.map((meal) => MealModel.fromJson(meal)).toList();
      } else {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          message: 'Failed to search meals',
        );
      }
    } catch (e) {
      print('Error searching meals: $e');
      rethrow;
    }
  }
}