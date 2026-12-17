import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

/// Persists and manages user preferences such as Dark Mode using GetStorage.
class SettingsController extends GetxController {
  SettingsController({GetStorage? storage}) : _storage = storage ?? GetStorage();

  static const String darkModeKey = 'isDarkMode';

  final GetStorage _storage;
  final RxBool isDarkMode = true.obs;

  ThemeMode get themeMode =>
      isDarkMode.value ? ThemeMode.dark : ThemeMode.light;

  String get activeModeLabel =>
      isDarkMode.value ? 'Dark Mode Active' : 'Light Mode Active';

  @override
  void onInit() {
    super.onInit();
    loadPreferences();
  }

  /// Loads persisted preferences from GetStorage.
  void loadPreferences() {
    final savedDarkMode = _storage.read<bool>(darkModeKey);
    isDarkMode.value = savedDarkMode ?? true;
  }

  /// Updates Dark Mode state, writes to GetStorage, and applies ThemeMode.
  Future<void> toggleDarkMode(bool value) async {
    isDarkMode.value = value;
    await _storage.write(darkModeKey, value);
    Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
  }

  /// Restores default Dark Minimalist appearance and persists it.
  Future<void> resetToDefault() async {
    await toggleDarkMode(true);
  }
}
