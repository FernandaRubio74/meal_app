import 'package:equatable/equatable.dart';
import '../../../domain/entities/category.dart';

abstract class CategoriesState extends Equatable {
  const CategoriesState();

  @override
  List<Object?> get props => [];
}

class CategoriesInitial extends CategoriesState {}

class CategoriesLoading extends CategoriesState {}

class CategoriesLoaded extends CategoriesState {
  final List<Category> categories;
  final List<Category> filteredCategories;

  const CategoriesLoaded({
    required this.categories,
    required this.filteredCategories,
  });

  @override
  List<Object?> get props => [categories, filteredCategories];

  CategoriesLoaded copyWith({
    List<Category>? categories,
    List<Category>? filteredCategories,
  }) {
    return CategoriesLoaded(
      categories: categories ?? this.categories,
      filteredCategories: filteredCategories ?? this.filteredCategories,
    );
  }
}

class CategoriesError extends CategoriesState {
  final String message;

  const CategoriesError(this.message);

  @override
  List<Object?> get props => [message];
}