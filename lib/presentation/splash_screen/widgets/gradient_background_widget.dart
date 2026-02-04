import 'package:flutter/material.dart';

/// Gradient background widget for splash screen
/// Creates blue-to-white gradient extending to screen edges
class GradientBackgroundWidget extends StatelessWidget {
  const GradientBackgroundWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            theme.colorScheme.primary,
            theme.colorScheme.primary.withValues(alpha: 0.7),
            theme.colorScheme.surface,
          ],
          stops: const [0.0, 0.5, 1.0],
        ),
      ),
    );
  }
}
