import 'package:get/get.dart';
import 'package:nexora/controllers/item_controller.dart';

/// Lazily registers [ItemController] when the List Item page is opened.
class ItemBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ItemController>(
      () => ItemController(),
    );
  }
}
