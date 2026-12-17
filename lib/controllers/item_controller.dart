import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexora/app/routes/app_routes.dart';
import 'package:nexora/models/item_model.dart';

/// Manages the item list state, category filtering, search, and detail navigation.
/// Registered lazily via [ItemBinding] on the `/items` route.
class ItemController extends GetxController {
  final TextEditingController searchTextController = TextEditingController();
  final RxList<ItemModel> items = <ItemModel>[].obs;
  final RxString selectedCategory = 'All'.obs;
  final RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    items.assignAll(ItemCatalog.items);
  }

  @override
  void onClose() {
    searchTextController.dispose();
    super.onClose();
  }

  /// Available categories including 'All'.
  List<String> get categories {
    final unique = <String>{};
    for (final item in items) {
      unique.add(item.category);
    }
    return ['All', ...unique];
  }

  /// Items filtered by the active category and search query.
  List<ItemModel> get filteredItems {
    final query = searchQuery.value.trim().toLowerCase();
    final category = selectedCategory.value;

    return items.where((item) {
      final matchesCategory = category == 'All' || item.category == category;
      if (!matchesCategory) return false;
      if (query.isEmpty) return true;
      return item.name.toLowerCase().contains(query) ||
          item.description.toLowerCase().contains(query) ||
          item.category.toLowerCase().contains(query);
    }).toList();
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
  }

  void updateSearch(String query) {
    searchQuery.value = query;
  }

  void clearFilters() {
    selectedCategory.value = 'All';
    searchQuery.value = '';
    searchTextController.clear();
  }

  /// Navigates to the detail screen using GetX named routes and arguments.
  void openItemDetail(ItemModel item) {
    Get.toNamed(
      AppRoutes.detail,
      arguments: item.toArguments(),
    );
  }
}
