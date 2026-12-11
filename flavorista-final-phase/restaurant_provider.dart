import 'package:flutter/material.dart';
import '../models/models.dart';
import '../services/mock_data_service.dart';

class RestaurantProvider extends ChangeNotifier {
  List<CategoryModel> _categories = [];
  List<Restaurant> _restaurants = [];
  List<MenuItem> _menuItems = [];
  List<ReviewModel> _reviews = [];

  String _selectedCategory = 'All';
  String _searchQuery = '';

  List<CategoryModel> get categories => _categories;
  List<Restaurant> get restaurants => _restaurants;
  List<MenuItem> get menuItems => _menuItems;
  List<ReviewModel> get reviews => _reviews;
  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;

  void loadInitialData() {
    _categories = MockDataService.getCategories();
    _restaurants = MockDataService.getRestaurants();
    _menuItems = MockDataService.getMenuItems();
    _reviews = List<ReviewModel>.from(MockDataService.getInitialReviews());
    notifyListeners();
  }

  void selectCategory(String categoryName) {
    _selectedCategory = categoryName;
    notifyListeners();
  }

  void updateSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  List<MenuItem> get filteredMenuItems {
    return _menuItems.where((item) {
      final matchesCategory =
          _selectedCategory == 'All' || item.categoryName == _selectedCategory;
      final query = _searchQuery.trim().toLowerCase();
      final matchesQuery = query.isEmpty ||
          item.name.toLowerCase().contains(query) ||
          item.categoryName.toLowerCase().contains(query) ||
          item.description.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  List<MenuItem> itemsForRestaurant(String restaurantId) {
    return _menuItems.where((item) => item.restaurantId == restaurantId).toList();
  }

  String restaurantNameById(String restaurantId) {
    final match = _restaurants.where((r) => r.id == restaurantId);
    return match.isEmpty ? 'Flavorista Kitchen' : match.first.name;
  }

  void addReview({
    required String targetName,
    required String reviewerName,
    required double rating,
    required String comment,
  }) {
    final newReview = ReviewModel(
      id: 'rev_${DateTime.now().millisecondsSinceEpoch}',
      targetName: targetName,
      reviewerName: reviewerName,
      rating: rating,
      comment: comment.trim(),
      createdAt: 'Just now',
    );
    _reviews.insert(0, newReview);
    notifyListeners();
  }
}
