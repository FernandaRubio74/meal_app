import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:dio/dio.dart';
import 'app.dart';
import 'data/datasources/meal_remote_datasource.dart';
import 'data/repositories/meal_repository.dart';

void main() {
  // Initialize Dio
  final dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );

  // Add interceptor for logging
  dio.interceptors.add(
    LogInterceptor(
      requestBody: true,
      responseBody: true,
      error: true,
      requestHeader: true,
      responseHeader: false,
    ),
  );

  // Create datasource and repository
  final remoteDataSource = MealRemoteDataSource(dio: dio);
  final mealRepository = MealRepository(remoteDataSource: remoteDataSource);

  runApp(
    MealFinderApp(mealRepository: mealRepository),
  );
}