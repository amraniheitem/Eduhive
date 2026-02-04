import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Custom app bar widget for educational mobile app.
/// Implements clean, professional interface with minimal elevation.
///
/// Features:
/// - Contextual title and actions
/// - Optional back navigation
/// - Role-based customization
/// - Smooth scroll-under elevation
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  /// App bar title text
  final String title;

  /// Optional leading widget (defaults to back button if canPop)
  final Widget? leading;

  /// Optional action widgets
  final List<Widget>? actions;

  /// Whether to show back button automatically
  final bool automaticallyImplyLeading;

  /// Whether to center the title
  final bool centerTitle;

  /// Optional background color override
  final Color? backgroundColor;

  /// Optional elevation override
  final double? elevation;

  const CustomAppBar({
    super.key,
    required this.title,
    this.leading,
    this.actions,
    this.automaticallyImplyLeading = true,
    this.centerTitle = false,
    this.backgroundColor,
    this.elevation,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return AppBar(
      title: Text(
        title,
        style: GoogleFonts.inter(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: theme.appBarTheme.foregroundColor,
          letterSpacing: 0.15,
        ),
      ),
      leading: leading,
      actions: actions != null
          ? [
              ...actions!,
              const SizedBox(width: 8), // Spacing from edge
            ]
          : null,
      automaticallyImplyLeading: automaticallyImplyLeading,
      centerTitle: centerTitle,
      backgroundColor: backgroundColor ?? theme.appBarTheme.backgroundColor,
      foregroundColor: theme.appBarTheme.foregroundColor,
      elevation: elevation ?? theme.appBarTheme.elevation,
      scrolledUnderElevation: theme.appBarTheme.scrolledUnderElevation,
      shadowColor: theme.appBarTheme.shadowColor,
      // Ensure proper touch targets (48dp minimum)
      toolbarHeight: 56,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(56);
}

/// Specialized app bar variant for student home screen
class CustomStudentAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  /// Student name for personalized greeting
  final String studentName;

  /// Optional action widgets
  final List<Widget>? actions;

  const CustomStudentAppBar({super.key, required this.studentName, this.actions});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppBar(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Hello, $studentName',
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: theme.appBarTheme.foregroundColor,
            ),
          ),
          Text(
            'Ready to learn today?',
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
      actions: actions != null ? [...actions!, const SizedBox(width: 8)] : null,
      automaticallyImplyLeading: false,
      backgroundColor: theme.appBarTheme.backgroundColor,
      foregroundColor: theme.appBarTheme.foregroundColor,
      elevation: theme.appBarTheme.elevation,
      scrolledUnderElevation: theme.appBarTheme.scrolledUnderElevation,
      shadowColor: theme.appBarTheme.shadowColor,
      toolbarHeight: 72, // Taller for two-line title
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(72);
}

/// Specialized app bar variant for teacher dashboard
class CustomTeacherAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  /// Teacher name for personalized greeting
  final String teacherName;

  /// Optional action widgets
  final List<Widget>? actions;

  const CustomTeacherAppBar({super.key, required this.teacherName, this.actions});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppBar(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Welcome, $teacherName',
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: theme.appBarTheme.foregroundColor,
            ),
          ),
          Text(
            'Manage your classes',
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
      actions: actions != null ? [...actions!, const SizedBox(width: 8)] : null,
      automaticallyImplyLeading: false,
      backgroundColor: theme.appBarTheme.backgroundColor,
      foregroundColor: theme.appBarTheme.foregroundColor,
      elevation: theme.appBarTheme.elevation,
      scrolledUnderElevation: theme.appBarTheme.scrolledUnderElevation,
      shadowColor: theme.appBarTheme.shadowColor,
      toolbarHeight: 72,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(72);
}
