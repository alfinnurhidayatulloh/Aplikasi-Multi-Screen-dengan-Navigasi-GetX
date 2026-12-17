import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:nexora/app/routes/app_pages.dart';
import 'package:nexora/app/routes/app_routes.dart';
import 'package:nexora/controllers/item_controller.dart';
import 'package:nexora/controllers/settings_controller.dart';
import 'package:nexora/main.dart';

void main() {
  late Directory tempDir;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    tempDir = await Directory.systemTemp.createTemp('nexora_test_storage_');

    const pathProviderChannel = MethodChannel('plugins.flutter.io/path_provider');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(pathProviderChannel, (call) async {
      return tempDir.path;
    });

    await GetStorage.init('NexoraTestBox');
  });

  tearDownAll(() async {
    try {
      if (await tempDir.exists()) {
        await tempDir.delete(recursive: true);
      }
    } catch (_) {
      // GetStorage may keep the test file lock open on Windows.
    }
  });

  setUp(() async {
    Get.reset();
    final box = GetStorage('NexoraTestBox');
    await box.erase();
  });

  test('AppPages registers all 4 required routes with distinct transitions', () {
    final routeMap = {for (final p in AppPages.routes) p.name: p};

    expect(
      routeMap.keys,
      containsAll([
        AppRoutes.home,
        AppRoutes.items,
        AppRoutes.detail,
        AppRoutes.settings,
      ]),
    );
    expect(routeMap[AppRoutes.items]!.binding, isNotNull);

    final distinctTransitions = AppPages.routes
        .map((page) => page.transition)
        .whereType<Transition>()
        .toSet();
    expect(distinctTransitions.length, greaterThanOrEqualTo(2));
  });

  testWidgets('Full NEXORA navigation, binding, arguments, and GetStorage flow',
      (WidgetTester tester) async {
    final storage = GetStorage('NexoraTestBox');
    final settingsController =
        Get.put(SettingsController(storage: storage), permanent: true);

    await tester.pumpWidget(NexoraApp(settingsController: settingsController));
    await tester.pumpAndSettle();

    // 1. Home renders properly and ItemController is NOT registered yet
    expect(find.text('NEXORA'), findsOneWidget);
    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('Manage Everything. Simply.'), findsOneWidget);
    expect(find.text('Explore Items'), findsWidgets);
    expect(find.text('Settings'), findsWidgets);
    expect(Get.isRegistered<ItemController>(), isFalse);

    // 2. Navigate to List Item via Explore Items button
    await tester.tap(find.text('Explore Items').first);
    await tester.pumpAndSettle();

    // Binding automatically registered ItemController
    expect(Get.currentRoute, AppRoutes.items);
    expect(Get.isRegistered<ItemController>(), isTrue);
    expect(find.text('MacBook Pro'), findsOneWidget);
    expect(find.text('iPhone 16'), findsOneWidget);

    // 3 & 4. Select an item and verify Detail Item receives arguments dynamically
    await tester.tap(find.text('iPhone 16'));
    await tester.pumpAndSettle();

    expect(Get.currentRoute, AppRoutes.detail);
    expect(find.text('iPhone 16'), findsOneWidget);
    expect(find.text('Smartphone modern.'), findsOneWidget);

    // 5. Back button returns to List Item, and selecting a different item shows different data
    final backToListBtn = find.text('Back to List Item');
    await tester.ensureVisible(backToListBtn);
    await tester.pumpAndSettle();
    await tester.tap(backToListBtn);
    await tester.pumpAndSettle();
    expect(Get.currentRoute, AppRoutes.items);

    await tester.tap(find.text('Mechanical Keyboard'));
    await tester.pumpAndSettle();
    expect(Get.currentRoute, AppRoutes.detail);
    expect(find.text('Mechanical Keyboard'), findsOneWidget);
    expect(find.text('Keyboard untuk mengetik.'), findsOneWidget);

    // Return to Home
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(Get.currentRoute, AppRoutes.home);

    // 6 & 7. Open Settings and toggle Dark Mode OFF
    await tester.tap(find.text('Settings').first);
    await tester.pumpAndSettle();
    expect(Get.currentRoute, AppRoutes.settings);
    expect(find.text('Dark Mode Active'), findsOneWidget);

    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();

    expect(settingsController.isDarkMode.value, isFalse);
    expect(storage.read<bool>(SettingsController.darkModeKey), isFalse);
    expect(find.text('Light Mode Active'), findsOneWidget);

    // 8 & 9. Simulate app restart with a fresh GetMaterialApp key and verify GetStorage preserves preference
    Get.reset();
    final restartedSettings =
        Get.put(SettingsController(storage: storage), permanent: true);
    await tester.pumpWidget(
      NexoraApp(
        key: UniqueKey(),
        settingsController: restartedSettings,
      ),
    );
    await tester.pumpAndSettle();

    expect(restartedSettings.isDarkMode.value, isFalse);
    expect(restartedSettings.themeMode, ThemeMode.light);
  });

  testWidgets('Mobile viewport renders without overflow and filtering works',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final storage = GetStorage('NexoraTestBox');
    final settingsController =
        Get.put(SettingsController(storage: storage), permanent: true);

    await tester.pumpWidget(
      NexoraApp(
        key: UniqueKey(),
        settingsController: settingsController,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Welcome Back'), findsOneWidget);

    await tester.tap(find.text('Explore Items').first);
    await tester.pumpAndSettle();

    // Filter by category (Mobile is visible without scrolling on 390px)
    await tester.tap(find.text('Mobile').first);
    await tester.pumpAndSettle();
    expect(find.text('iPhone 16'), findsOneWidget);
    expect(find.text('Tablet'), findsOneWidget);
    expect(find.text('MacBook Pro'), findsNothing);

    // Search query
    await tester.tap(find.text('All').first);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Monitor');
    await tester.pumpAndSettle();
    expect(find.text('Monitor 4K'), findsOneWidget);
    expect(find.text('iPhone 16'), findsNothing);
  });
}
