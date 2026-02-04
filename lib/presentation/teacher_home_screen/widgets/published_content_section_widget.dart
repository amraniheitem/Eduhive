import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

/// Collapsible section showing published content with swipe actions
class PublishedContentSectionWidget extends StatefulWidget {
  final List<Map<String, dynamic>> content;
  final Function(Map<String, dynamic>) onContentTap;
  final Function(Map<String, dynamic>) onEditPressed;
  final Function(Map<String, dynamic>) onDuplicatePressed;
  final Function(Map<String, dynamic>) onArchivePressed;
  final Function(Map<String, dynamic>) onAnalyticsPressed;
  final VoidCallback onViewAllPressed;

  const PublishedContentSectionWidget({
    super.key,
    required this.content,
    required this.onContentTap,
    required this.onEditPressed,
    required this.onDuplicatePressed,
    required this.onArchivePressed,
    required this.onAnalyticsPressed,
    required this.onViewAllPressed,
  });

  @override
  State<PublishedContentSectionWidget> createState() =>
      _PublishedContentSectionWidgetState();
}

class _PublishedContentSectionWidgetState
    extends State<PublishedContentSectionWidget> {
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
                  Text('Contenu publié', style: theme.textTheme.titleLarge),
                  SizedBox(width: 2.w),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 2.w,
                      vertical: 0.5.h,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.secondary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${widget.content.length}',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.secondary,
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
            itemCount: widget.content.length,
            separatorBuilder: (context, index) => SizedBox(height: 2.h),
            itemBuilder: (context, index) {
              return _buildContentCard(widget.content[index], theme);
            },
          ),
        ],
      ],
    );
  }

  Widget _buildContentCard(Map<String, dynamic> content, ThemeData theme) {
    return Slidable(
      key: ValueKey(content['id']),
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        children: [
          SlidableAction(
            onPressed: (context) => widget.onEditPressed(content),
            backgroundColor: theme.colorScheme.primary,
            foregroundColor: theme.colorScheme.onPrimary,
            icon: Icons.edit,
            label: 'Modifier',
          ),
          SlidableAction(
            onPressed: (context) => widget.onDuplicatePressed(content),
            backgroundColor: theme.colorScheme.secondary,
            foregroundColor: theme.colorScheme.onSecondary,
            icon: Icons.content_copy,
            label: 'Dupliquer',
          ),
          SlidableAction(
            onPressed: (context) => widget.onArchivePressed(content),
            backgroundColor: AppTheme.errorRed,
            foregroundColor: Colors.white,
            icon: Icons.archive,
            label: 'Archiver',
          ),
        ],
      ),
      child: Material(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(12),
        elevation: 2,
        shadowColor: theme.colorScheme.shadow,
        child: InkWell(
          onTap: () => widget.onContentTap(content),
          onLongPress: () => widget.onAnalyticsPressed(content),
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: EdgeInsets.all(3.w),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: CustomImageWidget(
                    imageUrl: content['thumbnail'] as String,
                    width: 20.w,
                    height: 20.w,
                    fit: BoxFit.cover,
                    semanticLabel: content['semanticLabel'] as String,
                  ),
                ),
                SizedBox(width: 3.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              content['title'] as String,
                              style: theme.textTheme.titleMedium,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          _buildContentTypeBadge(
                            content['type'] as String,
                            theme,
                          ),
                        ],
                      ),
                      SizedBox(height: 0.5.h),
                      Text(
                        content['subject'] as String,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      SizedBox(height: 1.h),
                      Row(
                        children: [
                          CustomIconWidget(
                            iconName: 'visibility',
                            color: theme.colorScheme.onSurfaceVariant,
                            size: 16,
                          ),
                          SizedBox(width: 1.w),
                          Text(
                            '${content['views']}',
                            style: theme.textTheme.bodySmall,
                          ),
                          SizedBox(width: 3.w),
                          CustomIconWidget(
                            iconName: 'thumb_up',
                            color: theme.colorScheme.onSurfaceVariant,
                            size: 16,
                          ),
                          SizedBox(width: 1.w),
                          Text(
                            '${content['likes']}',
                            style: theme.textTheme.bodySmall,
                          ),
                          SizedBox(width: 3.w),
                          CustomIconWidget(
                            iconName: 'comment',
                            color: theme.colorScheme.onSurfaceVariant,
                            size: 16,
                          ),
                          SizedBox(width: 1.w),
                          Text(
                            '${content['comments']}',
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                      SizedBox(height: 0.5.h),
                      Text(
                        _formatPublishedDate(
                          content['publishedDate'] as DateTime,
                        ),
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContentTypeBadge(String type, ThemeData theme) {
    IconData icon;
    Color color;

    switch (type) {
      case 'video':
        icon = Icons.play_circle_outline;
        color = theme.colorScheme.primary;
        break;
      case 'pdf':
        icon = Icons.picture_as_pdf;
        color = AppTheme.errorRed;
        break;
      default:
        icon = Icons.article;
        color = theme.colorScheme.onSurfaceVariant;
    }

    return Container(
      padding: EdgeInsets.all(1.w),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Icon(icon, color: color, size: 16),
    );
  }

  String _formatPublishedDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays < 1) {
      return 'Aujourd\'hui';
    } else if (difference.inDays < 7) {
      return 'Il y a ${difference.inDays} j';
    } else {
      return 'Il y a ${(difference.inDays / 7).floor()} sem';
    }
  }
}
