import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';
import './lesson_card_widget.dart';

/// Collapsible module section containing grouped lessons
class ModuleSectionWidget extends StatefulWidget {
  final Map<String, dynamic> module;
  final Function(Map<String, dynamic>) onLessonTap;
  final Function(Map<String, dynamic>) onLessonLongPress;

  const ModuleSectionWidget({
    super.key,
    required this.module,
    required this.onLessonTap,
    required this.onLessonLongPress,
  });

  @override
  State<ModuleSectionWidget> createState() => _ModuleSectionWidgetState();
}

class _ModuleSectionWidgetState extends State<ModuleSectionWidget> {
  bool _isExpanded = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final lessons = widget.module['lessons'] as List<Map<String, dynamic>>;
    final completedLessons = lessons
        .where((l) => (l['progress'] as double) >= 100.0)
        .length;

    return Container(
      margin: EdgeInsets.only(bottom: 2.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Module header
          GestureDetector(
            onTap: () => setState(() => _isExpanded = !_isExpanded),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              margin: EdgeInsets.symmetric(horizontal: 4.w),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.module['title'] as String,
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: theme.colorScheme.onPrimaryContainer,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 0.5.h),
                        Text(
                          '$completedLessons/${lessons.length} leçons terminées',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onPrimaryContainer
                                .withValues(alpha: 0.7),
                          ),
                        ),
                      ],
                    ),
                  ),
                  CustomIconWidget(
                    iconName: _isExpanded ? 'expand_less' : 'expand_more',
                    color: theme.colorScheme.onPrimaryContainer,
                    size: 6.w,
                  ),
                ],
              ),
            ),
          ),
          // Lessons list
          if (_isExpanded)
            Column(
              children: lessons.map((lesson) {
                return LessonCardWidget(
                  lesson: lesson,
                  onTap: () => widget.onLessonTap(lesson),
                  onLongPress: () => widget.onLessonLongPress(lesson),
                );
              }).toList(),
            ),
        ],
      ),
    );
  }
}
