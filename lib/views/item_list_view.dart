import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexora/app/routes/app_routes.dart';
import 'package:nexora/app/theme/app_theme.dart';
import 'package:nexora/controllers/item_controller.dart';
import 'package:nexora/widgets/custom_app_bar.dart';
import 'package:nexora/widgets/item_card.dart';

/// Displays all managed items with search and category filters.
/// Resolves [ItemController] exclusively via `Get.find()` registered by [ItemBinding].
class ItemListView extends StatelessWidget {
  const ItemListView({super.key});

  @override
  Widget build(BuildContext context) {
    final ItemController controller = Get.find<ItemController>();
    final palette = context.nexora;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1120),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
                  child: CustomAppBar(
                    title: 'Explore Items',
                    subtitle: 'Select an item to view full details',
                    trailing: AppBarActionButton(
                      icon: Icons.tune_rounded,
                      tooltip: 'Settings',
                      onTap: () => Get.toNamed(AppRoutes.settings),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Obx(
                    () => TextField(
                      controller: controller.searchTextController,
                      onChanged: controller.updateSearch,
                      decoration: InputDecoration(
                        hintText: 'Search items by name or category...',
                        prefixIcon: Icon(
                          Icons.search_rounded,
                          color: palette.textSecondary,
                        ),
                        suffixIcon: controller.searchQuery.value.isNotEmpty
                            ? IconButton(
                                onPressed: () {
                                  controller.searchTextController.clear();
                                  controller.updateSearch('');
                                },
                                icon: Icon(
                                  Icons.close_rounded,
                                  color: palette.textSecondary,
                                  size: 19,
                                ),
                              )
                            : null,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: 40,
                  child: Obx(() {
                    final categories = controller.categories;
                    final selected = controller.selectedCategory.value;

                    return ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      scrollDirection: Axis.horizontal,
                      itemCount: categories.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        final category = categories[index];
                        final isSelected = category == selected;

                        return GestureDetector(
                          onTap: () => controller.selectCategory(category),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 9,
                            ),
                            decoration: BoxDecoration(
                              gradient:
                                  isSelected ? palette.brandGradient : null,
                              color: isSelected ? null : palette.card,
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(
                                color: isSelected
                                    ? Colors.transparent
                                    : palette.border,
                              ),
                            ),
                            child: Text(
                              category,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: isSelected
                                    ? Colors.white
                                    : palette.textSecondary,
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  }),
                ),
                const SizedBox(height: 14),
                Expanded(
                  child: Obx(() {
                    final filtered = controller.filteredItems;
                    if (filtered.isEmpty) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 64,
                                height: 64,
                                decoration: BoxDecoration(
                                  color: palette.card,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: palette.border),
                                ),
                                child: Icon(
                                  Icons.search_off_rounded,
                                  color: palette.textSecondary,
                                  size: 30,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'No matching items found',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Try adjusting your search query or category filter.',
                                style: Theme.of(context).textTheme.bodyMedium,
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 18),
                              OutlinedButton.icon(
                                onPressed: controller.clearFilters,
                                icon: const Icon(Icons.refresh_rounded, size: 18),
                                label: const Text('Reset Filters'),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: palette.primary,
                                  side: BorderSide(color: palette.primary),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }

                    return LayoutBuilder(
                      builder: (context, constraints) {
                        final isWide = constraints.maxWidth >= 760;

                        if (isWide) {
                          return GridView.builder(
                            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                            itemCount: filtered.length,
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 14,
                              mainAxisSpacing: 14,
                              mainAxisExtent: 136,
                            ),
                            itemBuilder: (context, index) {
                              final item = filtered[index];
                              return ItemCard(
                                item: item,
                                onTap: () => controller.openItemDetail(item),
                              );
                            },
                          );
                        }

                        return ListView.separated(
                          padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                          itemCount: filtered.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final item = filtered[index];
                            return ItemCard(
                              item: item,
                              onTap: () => controller.openItemDetail(item),
                            );
                          },
                        );
                      },
                    );
                  }),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
