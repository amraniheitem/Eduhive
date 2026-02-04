import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

/// Collapsible section showing teacher's classes
class MyClassesSectionWidget extends StatefulWidget {
  final List<Map<String, dynamic>> classes;
  final Function(Map<String, dynamic>) onClassTap;
  final VoidCallback onViewAllPressed;

  const MyClassesSectionWidget({
    super.key,
    required this.classes,
    required this.onClassTap,
    required this.onViewAllPressed,
  });

  @override
  State<MyClassesSectionWidget> createState() => _MyClassesSectionWidgetState();
}

class _MyClassesSectionWidgetState extends State<MyClassesSectionWidget> {
  bool _isExpanded = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text('Mes classes', style: theme.textTheme.titleLarge),
                  SizedBox(width: 2.w),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 2.w,
                      vertical: 0.5.h,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${widget.classes.length}',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  TextButton(
                    onPressed: widget.onViewAllPressed,
                    child: Text(
                      'Tout voir',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: CustomIconWidget(
                      iconName: _isExpanded ? 'expand_less' : 'expand_more',
                      color: theme.colorScheme.onSurface,
                      size: 24,
                    ),
                    onPressed: () {
                      setState(() {
                        _isExpanded = !_isExpanded;
                      });
                    },
                  ),
                ],
              ),
            ],
          ),
        ),

        if (_isExpanded) ...[
          SizedBox(height: 1.h),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            itemCount: widget.classes.length,
            separatorBuilder: (context, index) => SizedBox(height: 2.h),
            itemBuilder: (context, index) {
              return _buildClassCard(widget.classes[index], theme);
            },
          ),
        ],
      ],
    );
  }

  Widget _buildClassCard(Map<String, dynamic> classData, ThemeData theme) {
    final nextLesson = classData['nextLesson'] as DateTime;
    final now = DateTime.now();
    final isUpcoming = nextLesson.difference(now).inHours < 3;

    return Material(
      color: theme.cardColor,
      borderRadius: BorderRadius.circular(12),
      elevation: 2,
      shadowColor: theme.colorScheme.shadow,
      child: InkWell(
        onTap: () => widget.onClassTap(classData),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: EdgeInsets.all(4.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 1.w,
                    height: 6.h,
                    decoration: BoxDecoration(
                      color: classData['color'] as Color,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          classData['name'] as String,
                          style: theme.textTheme.titleMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 0.5.h),
                        Row(
                          children: [
                            CustomIconWidget(
                              iconName: 'people',
                              color: theme.colorScheme.onSurfaceVariant,
                              size: 16,
                            ),
                            SizedBox(width: 1.w),
                            Text(
                              '${classData['studentCount']} élèves',
                              style: theme.textTheme.bodySmall,
                            ),
                            SizedBox(width: 3.w),
                            CustomIconWidget(
                              iconName: 'person',
                              color: AppTheme.successGreen,
                              size: 16,
                            ),
                            SizedBox(width: 1.w),
                            Text(
                              '${classData['activeStudents']} actifs',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: AppTheme.successGreen,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  if (isUpcoming)
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 2.w,
                        vertical: 0.5.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.warningOrange.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        'Bientôt',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: AppTheme.warningOrange,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ),
              SizedBox(height: 2.h),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Progression moyenne',
                          style: theme.textTheme.bodySmall,
                        ),
                        SizedBox(height: 1.h),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value:
                                (classData['averageProgress'] as double) / 100,
                            minHeight: 0.8.h,
                            backgroundColor: theme.colorScheme.outline
                                .withValues(alpha: 0.2),
                            valueColor: AlwaysStoppedAnimation<Color>(
                              classData['color'] as Color,
                            ),
                          ),
                        ),
                        SizedBox(height: 0.5.h),
                        Text(
                          '${(classData['averageProgress'] as double).toStringAsFixed(1)}%',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: classData['color'] as Color,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 4.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('Prochain cours', style: theme.textTheme.bodySmall),
                      SizedBox(height: 0.5.h),
                      Text(
                        _formatNextLesson(nextLesson),
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: isUpcoming
                              ? AppTheme.warningOrange
                              : theme.colorScheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatNextLesson(DateTime nextLesson) {
    final now = DateTime.now();
    final difference = nextLesson.difference(now);

    if (difference.inHours < 1) {
      return 'Dans ${difference.inMinutes} min';
    } else if (difference.inHours < 24) {
      return 'Dans ${difference.inHours} h';
    } else {
      return 'Dans ${difference.inDays} j';
    }
  }
}
