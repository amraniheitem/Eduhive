import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

/// Collapsible section showing engagement analytics
class AnalyticsSectionWidget extends StatefulWidget {
  final double engagementRate;
  final int totalViews;
  final double averageRating;
  final double completionRate;

  const AnalyticsSectionWidget({
    super.key,
    required this.engagementRate,
    required this.totalViews,
    required this.averageRating,
    required this.completionRate,
  });

  @override
  State<AnalyticsSectionWidget> createState() => _AnalyticsSectionWidgetState();
}

class _AnalyticsSectionWidgetState extends State<AnalyticsSectionWidget> {
  bool _isExpanded = false;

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
              Text('Analyses', style: theme.textTheme.titleLarge),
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
        ),

        if (_isExpanded) ...[
          SizedBox(height: 1.h),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 4.w),
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              color: theme.cardColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: theme.colorScheme.outline.withValues(alpha: 0.2),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Métriques d\'engagement',
                  style: theme.textTheme.titleMedium,
                ),
                SizedBox(height: 2.h),
                Row(
                  children: [
                    Expanded(
                      child: _buildMetricCard(
                        'Taux d\'engagement',
                        '${widget.engagementRate.toStringAsFixed(1)}%',
                        Icons.trending_up,
                        theme.colorScheme.primary,
                        theme,
                      ),
                    ),
                    SizedBox(width: 3.w),
                    Expanded(
                      child: _buildMetricCard(
                        'Vues totales',
                        '${widget.totalViews}',
                        Icons.visibility,
                        theme.colorScheme.secondary,
                        theme,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 2.h),
                Row(
                  children: [
                    Expanded(
                      child: _buildMetricCard(
                        'Note moyenne',
                        widget.averageRating.toStringAsFixed(1),
                        Icons.star,
                        AppTheme.warningOrange,
                        theme,
                      ),
                    ),
                    SizedBox(width: 3.w),
                    Expanded(
                      child: _buildMetricCard(
                        'Taux de complétion',
                        '${widget.completionRate.toStringAsFixed(1)}%',
                        Icons.check_circle,
                        AppTheme.successGreen,
                        theme,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 3.h),
                Text(
                  'Engagement hebdomadaire',
                  style: theme.textTheme.titleSmall,
                ),
                SizedBox(height: 2.h),
                SizedBox(
                  height: 25.h,
                  child: Semantics(
                    label:
                        "Graphique d'engagement hebdomadaire montrant les vues quotidiennes",
                    child: LineChart(
                      LineChartData(
                        gridData: FlGridData(
                          show: true,
                          drawVerticalLine: false,
                          horizontalInterval: 50,
                          getDrawingHorizontalLine: (value) {
                            return FlLine(
                              color: theme.colorScheme.outline.withValues(
                                alpha: 0.2,
                              ),
                              strokeWidth: 1,
                            );
                          },
                        ),
                        titlesData: FlTitlesData(
                          show: true,
                          rightTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          topTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 30,
                              interval: 1,
                              getTitlesWidget: (value, meta) {
                                const days = [
                                  'Lun',
                                  'Mar',
                                  'Mer',
                                  'Jeu',
                                  'Ven',
                                  'Sam',
                                  'Dim',
                                ];
                                if (value.toInt() >= 0 &&
                                    value.toInt() < days.length) {
                                  return Text(
                                    days[value.toInt()],
                                    style: theme.textTheme.labelSmall,
                                  );
                                }
                                return const Text('');
                              },
                            ),
                          ),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              interval: 50,
                              reservedSize: 40,
                              getTitlesWidget: (value, meta) {
                                return Text(
                                  value.toInt().toString(),
                                  style: theme.textTheme.labelSmall,
                                );
                              },
                            ),
                          ),
                        ),
                        borderData: FlBorderData(
                          show: true,
                          border: Border.all(
                            color: theme.colorScheme.outline.withValues(
                              alpha: 0.2,
                            ),
                          ),
                        ),
                        minX: 0,
                        maxX: 6,
                        minY: 0,
                        maxY: 200,
                        lineBarsData: [
                          LineChartBarData(
                            spots: const [
                              FlSpot(0, 120),
                              FlSpot(1, 145),
                              FlSpot(2, 130),
                              FlSpot(3, 165),
                              FlSpot(4, 155),
                              FlSpot(5, 140),
                              FlSpot(6, 175),
                            ],
                            isCurved: true,
                            color: theme.colorScheme.primary,
                            barWidth: 3,
                            isStrokeCapRound: true,
                            dotData: FlDotData(
                              show: true,
                              getDotPainter: (spot, percent, barData, index) {
                                return FlDotCirclePainter(
                                  radius: 4,
                                  color: theme.colorScheme.primary,
                                  strokeWidth: 2,
                                  strokeColor: theme.colorScheme.surface,
                                );
                              },
                            ),
                            belowBarData: BarAreaData(
                              show: true,
                              color: theme.colorScheme.primary.withValues(
                                alpha: 0.1,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildMetricCard(
    String label,
    String value,
    IconData icon,
    Color color,
    ThemeData theme,
  ) {
    return Container(
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 24),
          SizedBox(height: 1.h),
          Text(
            value,
            style: theme.textTheme.titleLarge?.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 0.5.h),
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(color: color),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
