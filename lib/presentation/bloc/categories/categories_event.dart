import 'package:equatable/equatable.dart';

abstract class CategoriesEvent extends Equatable {
  const CategoriesEvent();

  @override
  List<Object?> get props => [];
}

class LoadCategories extends CategoriesEvent {}

class SearchCategories extends CategoriesEvent {
  final String query;

  const SearchCategories(this.query);

  @override
  List<Object?> get props => [query];
}