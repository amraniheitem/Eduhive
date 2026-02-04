import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Custom tab bar widget for educational mobile app.
/// Implements Progressive Disclosure Navigation pattern.
///
/// Features:
/// - Clean, minimal design
/// - Smooth indicator animations
/// - Proper touch targets (48dp minimum)
/// - Educational context-appropriate styling
class CustomTabBar extends StatelessWidget implements PreferredSizeWidget {
  /// List of tab labels
  final List<String> tabs;

  /// Tab controller
  final TabController controller;

  /// Whether tabs should be scrollable
  final bool isScrollable;

  /// Optional indicator color override
  final Color? indicatorColor;

  /// Optional label color override
  final Color? labelColor;

  /// Optional unselected label color override
  final Color? unselectedLabelColor;

  const CustomTabBar({
    super.key,
    required this.tabs,
    required this.controller,
    this.isScrollable = false,
    this.indicatorColor,
    this.labelColor,
    this.unselectedLabelColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tabBarTheme = theme.tabBarTheme;

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(
          bottom: BorderSide(
            color: theme.colorScheme.outline.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
      ),
      child: TabBar(
        controller: controller,
        tabs: tabs
            .map(
              (label) => Tab(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    label,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
            )
            .toList(),
        isScrollable: isScrollable,
        labelColor: labelColor ?? tabBarTheme.labelColor,
        unselectedLabelColor:
            unselectedLabelColor ?? tabBarTheme.unselectedLabelColor,
        labelStyle: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
        unselectedLabelStyle: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.5,
        ),
        indicatorColor: indicatorColor ?? tabBarTheme.indicatorColor,
        indicatorSize: TabBarIndicatorSize.label,
        indicatorWeight: 3,
        // Smooth animation with 200ms duration
        splashFactory: NoSplash.splashFactory,
        overlayColor: WidgetStateProperty.all(Colors.transparent),
        // Ensure proper touch targets
        padding: const EdgeInsets.symmetric(vertical: 8),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(56);
}

/// Specialized tab bar variant for subject categories
class CustomSubjectTabBar extends StatelessWidget
    implements PreferredSizeWidget {
  /// List of subject category labels
  final List<String> categories;

  /// Tab controller
  final TabController controller;

  /// Optional category icons
  final List<IconData>? icons;

  const CustomSubjectTabBar({
    super.key,
    required this.categories,
    required this.controller,
    this.icons,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tabBarTheme = theme.tabBarTheme;

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(
          bottom: BorderSide(
            color: theme.colorScheme.outline.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
      ),
      child: TabBar(
        controller: controller,
        tabs: List.generate(categories.length, (index) {
          final hasIcons = icons != null && icons!.length > index;
          return Tab(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (hasIcons) ...[
                  Icon(icons![index], size: 20),
                  const SizedBox(width: 8),
                ],
                Text(
                  categories[index],
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          );
        }),
        isScrollable: true,
        labelColor: tabBarTheme.labelColor,
        unselectedLabelColor: tabBarTheme.unselectedLabelColor,
        labelStyle: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
        unselectedLabelStyle: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.5,
        ),
        indicatorColor: tabBarTheme.indicatorColor,
        indicatorSize: TabBarIndicatorSize.label,
        indicatorWeight: 3,
        splashFactory: NoSplash.splashFactory,
        overlayColor: WidgetStateProperty.all(Colors.transparent),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        tabAlignment: TabAlignment.start,
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(56);
}

/// Specialized tab bar variant for progress tracking views
class CustomProgressTabBar extends StatelessWidget
    implements PreferredSizeWidget {
  /// List of progress view labels
  final List<String> views;

  /// Tab controller
  final TabController controller;

  const CustomProgressTabBar({
    super.key,
    required this.views,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: TabBar(
        controller: controller,
        tabs: views
            .map(
              (label) => Tab(
                child: Text(
                  label,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            )
            .toList(),
        labelColor: theme.colorScheme.onPrimary,
        unselectedLabelColor: theme.colorScheme.onSurfaceVariant,
        labelStyle: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
        unselectedLabelStyle: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.5,
        ),
        indicator: BoxDecoration(
          color: theme.colorScheme.primary,
          borderRadius: BorderRadius.circular(10),
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: Colors.transparent,
        splashFactory: NoSplash.splashFactory,
        overlayColor: WidgetStateProperty.all(Colors.transparent),
        padding: const EdgeInsets.all(4),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(64);
}
