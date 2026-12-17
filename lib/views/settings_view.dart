import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexora/app/theme/app_theme.dart';
import 'package:nexora/controllers/settings_controller.dart';
import 'package:nexora/widgets/custom_app_bar.dart';

/// Settings screen with persistent Dark Mode toggle using GetStorage.
class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final SettingsController controller = Get.find<SettingsController>();
    final palette = context.nexora;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 820),
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomAppBar(
                    title: 'Settings',
                    subtitle: 'Appearance, application & user preferences',
                    onBackPressed: () => Get.back(),
                  ),
                  const SizedBox(height: 26),

                  // A. Appearance
                  _SectionHeader(
                    label: 'A. APPEARANCE',
                    icon: Icons.palette_outlined,
                    color: palette.primary,
                  ),
                  const SizedBox(height: 10),
                  Obx(() {
                    final isDark = controller.isDarkMode.value;

                    return Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: palette.card,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: palette.border),
                      ),
                      child: Row(
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 240),
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: (isDark
                                      ? palette.primary
                                      : palette.secondary)
                                  .withValues(alpha: 0.16),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(
                              isDark
                                  ? Icons.dark_mode_rounded
                                  : Icons.light_mode_rounded,
                              color:
                                  isDark ? palette.primary : palette.secondary,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Dark Mode',
                                  style:
                                      Theme.of(context).textTheme.titleMedium,
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  isDark
                                      ? 'Minimalist dark canvas (#0B0B0F) enabled'
                                      : 'Clean light interface enabled',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                          Switch(
                            value: isDark,
                            onChanged: controller.toggleDarkMode,
                          ),
                        ],
                      ),
                    );
                  }),
                  const SizedBox(height: 24),

                  // B. Application
                  _SectionHeader(
                    label: 'B. APPLICATION',
                    icon: Icons.apps_rounded,
                    color: palette.secondary,
                  ),
                  const SizedBox(height: 10),
                  Container(
                    decoration: BoxDecoration(
                      color: palette.card,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: palette.border),
                    ),
                    child: Column(
                      children: [
                        _SettingsInfoRow(
                          icon: Icons.auto_awesome_mosaic_rounded,
                          iconColor: palette.primary,
                          title: 'Application Name',
                          value: 'NEXORA',
                        ),
                        Divider(height: 1, color: palette.border),
                        _SettingsInfoRow(
                          icon: Icons.verified_outlined,
                          iconColor: palette.secondary,
                          title: 'Version',
                          value: 'v1.0.0',
                        ),
                        Divider(height: 1, color: palette.border),
                        const _SettingsInfoRow(
                          icon: Icons.flutter_dash_rounded,
                          iconColor: Color(0xFF5EEAD4),
                          title: 'Technology Stack',
                          value: 'Flutter & GetX',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // C. Preferences
                  _SectionHeader(
                    label: 'C. PREFERENCES',
                    icon: Icons.tune_rounded,
                    color: const Color(0xFF5EEAD4),
                  ),
                  const SizedBox(height: 10),
                  Obx(() {
                    final isDark = controller.isDarkMode.value;

                    return Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: palette.card,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: palette.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Active Mode Status',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Persisted automatically with GetStorage',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium,
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: (isDark
                                          ? palette.primary
                                          : palette.secondary)
                                      .withValues(alpha: 0.14),
                                  borderRadius: BorderRadius.circular(999),
                                  border: Border.all(
                                    color: (isDark
                                            ? palette.primary
                                            : palette.secondary)
                                        .withValues(alpha: 0.35),
                                  ),
                                ),
                                child: Text(
                                  controller.activeModeLabel,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: isDark
                                        ? palette.primary
                                        : palette.secondary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Divider(height: 1, color: palette.border),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  'Quick Toggle Theme',
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),
                              ),
                              TextButton.icon(
                                onPressed: () =>
                                    controller.toggleDarkMode(!isDark),
                                icon: Icon(
                                  isDark
                                      ? Icons.light_mode_rounded
                                      : Icons.dark_mode_rounded,
                                  size: 18,
                                ),
                                label: Text(
                                  isDark ? 'Switch to Light' : 'Switch to Dark',
                                ),
                                style: TextButton.styleFrom(
                                  foregroundColor: palette.primary,
                                ),
                              ),
                            ],
                          ),
                          if (!isDark) ...[
                            const SizedBox(height: 8),
                            Align(
                              alignment: Alignment.centerRight,
                              child: OutlinedButton.icon(
                                onPressed: controller.resetToDefault,
                                icon: const Icon(Icons.restore_rounded, size: 17),
                                label: const Text('Reset to Default Dark'),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: palette.textSecondary,
                                  side: BorderSide(color: palette.border),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.label,
    required this.icon,
    required this.color,
  });

  final String label;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.0,
            color: color,
          ),
        ),
      ],
    );
  }
}

class _SettingsInfoRow extends StatelessWidget {
  const _SettingsInfoRow({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    final palette = context.nexora;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: iconColor, size: 19),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              title,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: palette.textSecondary,
                  fontSize: 14,
                ),
          ),
        ],
      ),
    );
  }
}
