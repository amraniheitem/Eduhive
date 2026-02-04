import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

/// Progress summary card showing lessons completed, time spent, and badges
class ProgressSummaryCardWidget extends StatelessWidget {
  final int lessonsCompleted;
  final int totalLessons;
  final String timeSpent;
  final int badgesEarned;

  const ProgressSummaryCardWidget({
    super.key,
    required this.lessonsCompleted,
    required this.totalLessons,
    required this.timeSpent,
    required this.badgesEarned,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.shadow,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem(
            context,
            icon: 'check_circle',
            value: '$lessonsCompleted/$totalLessons',
            label: 'Leçons',
            color: theme.colorScheme.primary,
          ),
          Container(
            width: 1,
            height: 8.h,
            color: theme.colorScheme.outline.withValues(alpha: 0.2),
          ),
          _buildStatItem(
            context,
            icon: 'schedule',
            value: timeSpent,
            label: 'Temps',
            color: AppTheme.successGreen,
          ),
          Container(
            width: 1,
            height: 8.h,
            color: theme.colorScheme.outline.withValues(alpha: 0.2),
          ),
          _buildStatItem(
            context,
            icon: 'emoji_events',
            value: badgesEarned.toString(),
            label: 'Badges',
            color: AppTheme.warningOrange,
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(
    BuildContext context, {
    required String icon,
    required String value,
    required String label,
    required Color color,
  }) {
    final theme = Theme.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomIconWidget(iconName: icon, color: color, size: 6.w),
        SizedBox(height: 1.h),
        Text(
          value,
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.onSurface,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 0.5.h),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
