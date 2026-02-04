import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

/// Rating widget with star interface and feedback
class RatingWidget extends StatefulWidget {
  final double currentRating;
  final Function(double, String) onSubmitRating;

  const RatingWidget({
    super.key,
    required this.currentRating,
    required this.onSubmitRating,
  });

  @override
  State<RatingWidget> createState() => _RatingWidgetState();
}

class _RatingWidgetState extends State<RatingWidget> {
  double _selectedRating = 0.0;
  final TextEditingController _feedbackController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _selectedRating = widget.currentRating;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Évaluer cette leçon',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 2.h),

          // Star rating
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (index) {
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedRating = (index + 1).toDouble();
                  });
                },
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 1.w),
                  child: CustomIconWidget(
                    iconName: _selectedRating > index ? 'star' : 'star_border',
                    color: _selectedRating > index
                        ? AppTheme.warningOrange
                        : theme.colorScheme.onSurfaceVariant,
                    size: 10.w,
                  ),
                ),
              );
            }),
          ),

          SizedBox(height: 2.h),

          // Rating text
          Center(
            child: Text(
              _selectedRating == 0
                  ? 'Sélectionnez une note'
                  : _selectedRating == 1
                  ? 'Très mauvais'
                  : _selectedRating == 2
                  ? 'Mauvais'
                  : _selectedRating == 3
                  ? 'Moyen'
                  : _selectedRating == 4
                  ? 'Bon'
                  : 'Excellent',
              style: theme.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w600,
                color: theme.colorScheme.primary,
              ),
            ),
          ),

          SizedBox(height: 3.h),

          // Feedback input
          Text(
            'Votre avis (optionnel)',
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 1.h),
          TextField(
            controller: _feedbackController,
            maxLines: 4,
            decoration: InputDecoration(
              hintText: 'Partagez votre expérience avec cette leçon...',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),

          SizedBox(height: 2.h),

          // Submit button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _selectedRating > 0
                  ? () {
                      widget.onSubmitRating(
                        _selectedRating,
                        _feedbackController.text,
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Merci pour votre évaluation!'),
                          backgroundColor: AppTheme.successGreen,
                        ),
                      );
                    }
                  : null,
              child: Text('Soumettre l\'évaluation'),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }
}
