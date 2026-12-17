import 'package:get/get.dart';
import 'package:nexora/app/bindings/item_binding.dart';
import 'package:nexora/app/routes/app_routes.dart';
import 'package:nexora/views/detail_view.dart';
import 'package:nexora/views/home_view.dart';
import 'package:nexora/views/item_list_view.dart';
import 'package:nexora/views/settings_view.dart';

/// Centralized GetX named routes and page transitions.
class AppPages {
  static const String initial = AppRoutes.home;

  static final List<GetPage<dynamic>> routes = [
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 280),
    ),
    GetPage(
      name: AppRoutes.items,
      page: () => const ItemListView(),
      binding: ItemBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 320),
    ),
    GetPage(
      name: AppRoutes.detail,
      page: () => const DetailView(),
      transition: Transition.zoom,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.settings,
      page: () => const SettingsView(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 280),
    ),
  ];
}
