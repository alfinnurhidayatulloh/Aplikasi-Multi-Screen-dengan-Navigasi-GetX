import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexora/app/routes/app_routes.dart';
import 'package:nexora/app/theme/app_theme.dart';
import 'package:nexora/controllers/settings_controller.dart';
import 'package:nexora/models/item_model.dart';
import 'package:nexora/widgets/custom_app_bar.dart';
import 'package:nexora/widgets/item_card.dart';
import 'package:nexora/widgets/navigation_card.dart';
import 'package:nexora/widgets/stat_card.dart';

/// Main dashboard screen of NEXORA.
class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.nexora;
    final settingsController = Get.find<SettingsController>();
    final items = ItemCatalog.items;
    final recentItems = ItemCatalog.recentItems;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1120),
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: const Duration(milliseconds: 420),
                curve: Curves.easeOutCubic,
                builder: (context, value, child) {
                  return Opacity(
                    opacity: value,
                    child: Transform.translate(
                      offset: Offset(0, 14 * (1 - value)),
                      child: child,
                    ),
                  );
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomAppBar(
                      title: 'NEXORA',
                      subtitle: 'Workspace Manager',
                      showBackButton: false,
                      showBrandLogo: true,
                      trailing: AppBarActionButton(
                        icon: Icons.tune_rounded,
                        tooltip: 'Settings',
                        onTap: () => Get.toNamed(AppRoutes.settings),
                      ),
                    ),
                    const SizedBox(height: 24),
                    _HeroWelcomeCard(
                      onExploreItems: () => Get.toNamed(AppRoutes.items),
                      onOpenSettings: () => Get.toNamed(AppRoutes.settings),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Overview',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 12),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final isWide = constraints.maxWidth >= 720;
                        final cards = [
                          StatCard(
                            label: 'Total Items',
                            value: '${items.length}',
                            icon: Icons.inventory_2_rounded,
                            accentColor: palette.primary,
                            caption: 'Catalog',
                          ),
                          StatCard(
                            label: 'Categories',
                            value: '${ItemCatalog.categoryCount}',
                            icon: Icons.grid_view_rounded,
                            accentColor: palette.secondary,
                            caption: 'Organized',
                          ),
                          Obx(
                            () => StatCard(
                              label: 'Appearance',
                              value: settingsController.isDarkMode.value
                                  ? 'Dark'
                                  : 'Light',
                              icon: settingsController.isDarkMode.value
                                  ? Icons.dark_mode_rounded
                                  : Icons.light_mode_rounded,
                              accentColor: const Color(0xFF5EEAD4),
                              caption: 'Saved',
                            ),
                          ),
                        ];

                        if (isWide) {
                          return Row(
                            children: [
                              Expanded(child: cards[0]),
                              const SizedBox(width: 14),
                              Expanded(child: cards[1]),
                              const SizedBox(width: 14),
                              Expanded(child: cards[2]),
                            ],
                          );
                        }

                        return Column(
                          children: [
                            Row(
                              children: [
                                Expanded(child: cards[0]),
                                const SizedBox(width: 12),
                                Expanded(child: cards[1]),
                              ],
                            ),
                            const SizedBox(height: 12),
                            SizedBox(width: double.infinity, child: cards[2]),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 28),
                    Text(
                      'Quick Access',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 12),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final isWide = constraints.maxWidth >= 720;
                        final itemNavCard = NavigationCard(
                          title: 'Explore Items',
                          subtitle:
                              'Browse ${items.length} workspace items, filter by category, and view details.',
                          icon: Icons.layers_rounded,
                          accentColor: palette.primary,
                          badgeText: '${items.length} items',
                          onTap: () => Get.toNamed(AppRoutes.items),
                        );
                        final settingsNavCard = NavigationCard(
                          title: 'Settings',
                          subtitle:
                              'Customize Dark Mode appearance and view NEXORA app info.',
                          icon: Icons.settings_rounded,
                          accentColor: palette.secondary,
                          badgeText: 'Preferences',
                          onTap: () => Get.toNamed(AppRoutes.settings),
                        );

                        if (isWide) {
                          return Row(
                            children: [
                              Expanded(child: itemNavCard),
                              const SizedBox(width: 14),
                              Expanded(child: settingsNavCard),
                            ],
                          );
                        }

                        return Column(
                          children: [
                            itemNavCard,
                            const SizedBox(height: 12),
                            settingsNavCard,
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 28),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            'Recent Items',
                            style: Theme.of(context).textTheme.titleLarge,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        TextButton.icon(
                          onPressed: () => Get.toNamed(AppRoutes.items),
                          icon: const Text('See All'),
                          label: const Icon(
                            Icons.arrow_forward_rounded,
                            size: 16,
                          ),
                          style: TextButton.styleFrom(
                            foregroundColor: palette.primary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final isWide = constraints.maxWidth >= 760;
                        if (isWide) {
                          return GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: recentItems.length,
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 14,
                              mainAxisSpacing: 14,
                              mainAxisExtent: 108,
                            ),
                            itemBuilder: (context, index) {
                              final item = recentItems[index];
                              return ItemCard(
                                item: item,
                                compact: true,
                                onTap: () => Get.toNamed(
                                  AppRoutes.detail,
                                  arguments: item.toArguments(),
                                ),
                              );
                            },
                          );
                        }

                        return Column(
                          children: [
                            for (int i = 0; i < recentItems.length; i++) ...[
                              ItemCard(
                                item: recentItems[i],
                                compact: true,
                                onTap: () => Get.toNamed(
                                  AppRoutes.detail,
                                  arguments: recentItems[i].toArguments(),
                                ),
                              ),
                              if (i < recentItems.length - 1)
                                const SizedBox(height: 12),
                            ],
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HeroWelcomeCard extends StatelessWidget {
  const _HeroWelcomeCard({
    required this.onExploreItems,
    required this.onOpenSettings,
  });

  final VoidCallback onExploreItems;
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    final palette = context.nexora;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: palette.card,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: palette.border),
        gradient: LinearGradient(
          colors: [
            palette.primary.withValues(alpha: 0.14),
            palette.secondary.withValues(alpha: 0.06),
            palette.card,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: palette.primary.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color: palette.primary.withValues(alpha: 0.35),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: palette.secondary,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'DASHBOARD WORKSPACE',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.9,
                    color: palette.primary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Welcome Back',
            style: Theme.of(context).textTheme.displaySmall,
          ),
          const SizedBox(height: 6),
          Text(
            'Manage Everything. Simply.',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: palette.secondary,
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 10),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Text(
              'Aplikasi manajemen item sederhana dengan navigasi GetX multi-halaman, inspeksi detail dinamis, dan penyimpanan preferensi lokal.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          const SizedBox(height: 22),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _PrimaryGradientButton(
                label: 'Explore Items',
                icon: Icons.explore_rounded,
                onTap: onExploreItems,
              ),
              _SecondaryOutlineButton(
                label: 'Settings',
                icon: Icons.settings_outlined,
                onTap: onOpenSettings,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PrimaryGradientButton extends StatelessWidget {
  const _PrimaryGradientButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.nexora;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Ink(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          decoration: BoxDecoration(
            gradient: palette.brandGradient,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: palette.primary.withValues(alpha: 0.28),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: Colors.white, size: 19),
              const SizedBox(width: 9),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 14.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SecondaryOutlineButton extends StatelessWidget {
  const _SecondaryOutlineButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.nexora;

    return Material(
      color: palette.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: palette.border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: palette.textPrimary, size: 19),
              const SizedBox(width: 9),
              Text(
                label,
                style: TextStyle(
                  color: palette.textPrimary,
                  fontWeight: FontWeight.w600,
                  fontSize: 14.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
