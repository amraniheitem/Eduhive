import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

/// Loading animation widget for splash screen
/// Displays animated books/pencils to show initialization progress
class LoadingAnimationWidget extends StatefulWidget {
  const LoadingAnimationWidget({super.key});

  @override
  State<LoadingAnimationWidget> createState() => _LoadingAnimationWidgetState();
}

class _LoadingAnimationWidgetState extends State<LoadingAnimationWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);

    _animation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(3, (index) {
            final delay = index * 0.2;
            final animationValue = (_animation.value - delay).clamp(0.0, 1.0);

            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 1.w),
              child: Transform.translate(
                offset: Offset(0, -10 * animationValue),
                child: CustomIconWidget(
                  iconName: index == 0
                      ? 'menu_book'
                      : index == 1
                      ? 'edit'
                      : 'lightbulb',
                  color: theme.colorScheme.primary.withValues(
                    alpha: 0.3 + (0.7 * animationValue),
                  ),
                  size: 8.w,
                ),
              ),
            );
          }),
        );
      },
    );
  }
}
