import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

/// Card displaying recent student activity
class RecentActivityCardWidget extends StatelessWidget {
  final Map<String, dynamic> activity;
  final VoidCallback onTap;

  const RecentActivityCardWidget({
    super.key,
    required this.activity,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final type = activity['type'] as String;
    final status = activity['status'] as String;

    return Material(
      color: theme.cardColor,
      borderRadius: BorderRadius.circular(12),
      elevation: 2,
      shadowColor: theme.colorScheme.shadow,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: 70.w,
          padding: EdgeInsets.all(3.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 10.w,
                    height: 10.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: _getStatusColor(status, theme),
                        width: 2,
                      ),
                    ),
                    child: ClipOval(
                      child: CustomImageWidget(
                        imageUrl: activity['studentAvatar'] as String,
                        width: 10.w,
                        height: 10.w,
                        fit: BoxFit.cover,
                        semanticLabel: activity['semanticLabel'] as String,
                      ),
                    ),
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          activity['studentName'] as String,
                          style: theme.textTheme.titleSmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          _getTimeAgo(activity['timestamp'] as DateTime),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _buildStatusBadge(status, theme),
                ],
              ),
              SizedBox(height: 2.h),
              Text(
                activity['action'] as String,
                style: theme.textTheme.bodyMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 1.h),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
                decoration: BoxDecoration(
                  color: _getTypeColor(type, theme).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomIconWidget(
                      iconName: _getTypeIcon(type),
                      color: _getTypeColor(type, theme),
                      size: 16,
                    ),
                    SizedBox(width: 2.w),
                    Expanded(
                      child: Text(
                        activity['lessonTitle'] as String,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: _getTypeColor(type, theme),
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusBadge(String status, ThemeData theme) {
    Color color;
    String label;

    switch (status) {
      case 'pending':
        color = AppTheme.warningOrange;
        label = 'En attente';
        break;
      case 'new':
        color = theme.colorScheme.primary;
        label = 'Nouveau';
        break;
      case 'completed':
        color = AppTheme.successGreen;
        label = 'Terminé';
        break;
      default:
        color = theme.colorScheme.onSurfaceVariant;
        label = status;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelSmall?.copyWith(
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Color _getStatusColor(String status, ThemeData theme) {
    switch (status) {
      case 'pending':
        return AppTheme.warningOrange;
      case 'new':
        return theme.colorScheme.primary;
      case 'completed':
        return AppTheme.successGreen;
      default:
        return theme.colorScheme.onSurfaceVariant;
    }
  }

  Color _getTypeColor(String type, ThemeData theme) {
    switch (type) {
      case 'submission':
        return theme.colorScheme.primary;
      case 'question':
        return theme.colorScheme.tertiary;
      case 'completion':
        return AppTheme.successGreen;
      default:
        return theme.colorScheme.onSurfaceVariant;
    }
  }

  String _getTypeIcon(String type) {
    switch (type) {
      case 'submission':
        return 'assignment_turned_in';
      case 'question':
        return 'help_outline';
      case 'completion':
        return 'check_circle_outline';
      default:
        return 'info_outline';
    }
  }

  String _getTimeAgo(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 60) {
      return 'Il y a ${difference.inMinutes} min';
    } else if (difference.inHours < 24) {
      return 'Il y a ${difference.inHours} h';
    } else {
      return 'Il y a ${difference.inDays} j';
    }
  }
}
