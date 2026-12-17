import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:nexora/app/routes/app_pages.dart';
import 'package:nexora/app/theme/app_theme.dart';
import 'package:nexora/controllers/settings_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  final settingsController = Get.put(SettingsController(), permanent: true);

  runApp(NexoraApp(settingsController: settingsController));
}

/// Root GetMaterialApp configured with named routes, transitions, and persisted theme.
class NexoraApp extends StatelessWidget {
  const NexoraApp({
    super.key,
    required this.settingsController,
  });

  final SettingsController settingsController;

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'NEXORA',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: settingsController.themeMode,
      initialRoute: AppPages.initial,
      getPages: AppPages.routes,
    );
  }
}
