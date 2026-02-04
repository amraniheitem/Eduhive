import 'package:eduhive_app/presentation/student_home_screen/widgets/progress_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/ai_assistant_prompt_widget.dart';
import './widgets/greeting_header_widget.dart';
import './widgets/subject_grid_widget.dart';

class StudentHomeScreenInitialPage extends StatefulWidget {
  const StudentHomeScreenInitialPage({super.key});

  @override
  State<StudentHomeScreenInitialPage> createState() =>
      _StudentHomeScreenInitialPageState();
}

class _StudentHomeScreenInitialPageState
    extends State<StudentHomeScreenInitialPage> {
  bool _isRefreshing = false;

  final Map<String, dynamic> studentData = {
    "name": "Sophie Martin",
    "overallProgress": 68,
    "completedLessons": 24,
    "totalLessons": 35,
    "weeklyGoal": 85,
    "weeklyProgress": 72,
    "bookmarkedLessons": [
      {"id": 1, "title": "Les fractions", "subject": "Mathématiques"},
      {"id": 2, "title": "La photosynthèse", "subject": "Sciences"},
    ],
  };

  final List<Map<String, dynamic>> subjects = [
    {
      "id": 1,
      "name": "Mathématiques",
      "icon": "calculate",
      "color": Color(0xFF4A90E2),
      "progress": 75,
      "lessonCount": 12,
      "completedLessons": 9,
      "image":
          "https://img.rocket.new/generatedImages/rocket_gen_img_18fbb06bb-1765200305633.png",
      "semanticLabel":
          "Blue calculator icon on white background representing mathematics subject",
    },
    {
      "id": 2,
      "name": "Sciences",
      "icon": "science",
      "color": Color(0xFF2ECC71),
      "progress": 60,
      "lessonCount": 10,
      "completedLessons": 6,
      "image":
          "https://img.rocket.new/generatedImages/rocket_gen_img_169f79bb3-1768563717709.png",
      "semanticLabel":
          "Green laboratory beaker with liquid representing science subject",
    },
    {
      "id": 3,
      "name": "Histoire",
      "icon": "history_edu",
      "color": Color(0xFFF39C12),
      "progress": 82,
      "lessonCount": 8,
      "completedLessons": 7,
      "image":
          "https://img.rocket.new/generatedImages/rocket_gen_img_11b055b81-1768578607410.png",
      "semanticLabel":
          "Yellow ancient scroll on wooden surface representing history subject",
    },
    {
      "id": 4,
      "name": "Arts",
      "icon": "palette",
      "color": Color(0xFF9B59B6),
      "progress": 55,
      "lessonCount": 6,
      "completedLessons": 3,
      "image": "https://images.unsplash.com/photo-1600097459519-73ab5c0e7b56",
      "semanticLabel":
          "Purple artist palette with colorful paint representing arts subject",
    },
  ];

  final List<Map<String, dynamic>> achievements = [
    {
      "id": 1,
      "title": "Premier pas",
      "description": "Complétez votre première leçon",
      "icon": "emoji_events",
      "unlocked": true,
    },
    {
      "id": 2,
      "title": "Mathématicien",
      "description": "Terminez 10 leçons de mathématiques",
      "icon": "workspace_premium",
      "unlocked": true,
    },
  ];

  Future<void> _handleRefresh() async {
    setState(() => _isRefreshing = true);

    await Future.delayed(const Duration(milliseconds: 1500));

    setState(() {
      _isRefreshing = false;
      studentData["overallProgress"] =
          (studentData["overallProgress"] as int) + 2;
      studentData["completedLessons"] =
          (studentData["completedLessons"] as int) + 1;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Progrès mis à jour ! 🎉'),
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _showAchievementDialog() {
    showDialog(
      context: context,
      builder: (context) {
        final theme = Theme.of(context);
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: EdgeInsets.all(4.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomIconWidget(
                  iconName: 'emoji_events',
                  color: AppTheme.warningOrange,
                  size: 60,
                ),
                SizedBox(height: 2.h),
                Text(
                  'Nouveau succès débloqué !',
                  style: theme.textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 1.h),
                Text(
                  'Vous avez atteint un nouveau jalon d\'apprentissage',
                  style: theme.textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 3.h),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text('Continuer'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _navigateToSubjectDetail(Map<String, dynamic> subject) {
    Navigator.of(
      context,
      rootNavigator: true,
    ).pushNamed('/subject-detail-screen', arguments: subject);
  }

  void _showSubjectQuickActions(Map<String, dynamic> subject) {
    final theme = Theme.of(context);
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.all(4.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 12.w,
                  height: 0.5.h,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.outline.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  subject["name"] as String,
                  style: theme.textTheme.titleLarge,
                ),
                SizedBox(height: 3.h),
                ListTile(
                  leading: CustomIconWidget(
                    iconName: 'play_circle',
                    color: theme.colorScheme.primary,
                    size: 24,
                  ),
                  title: Text('Continuer l\'apprentissage'),
                  onTap: () {
                    Navigator.pop(context);
                    _navigateToSubjectDetail(subject);
                  },
                ),
                ListTile(
                  leading: CustomIconWidget(
                    iconName: 'bar_chart',
                    color: AppTheme.successGreen,
                    size: 24,
                  ),
                  title: Text('Voir les progrès'),
                  onTap: () {
                    Navigator.pop(context);
                    _navigateToSubjectDetail(subject);
                  },
                ),
                ListTile(
                  leading: CustomIconWidget(
                    iconName: 'bookmark',
                    color: AppTheme.warningOrange,
                    size: 24,
                  ),
                  title: Text('Marquer comme favori'),
                  onTap: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${subject["name"]} ajouté aux favoris'),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },
                ),
                SizedBox(height: 2.h),
              ],
            ),
          ),
        );
      },
    );
  }

  void _navigateToBookmarkedLesson() {
    if ((studentData["bookmarkedLessons"] as List).isNotEmpty) {
      final firstBookmark =
          (studentData["bookmarkedLessons"] as List)[0] as Map<String, dynamic>;
      Navigator.of(
        context,
        rootNavigator: true,
      ).pushNamed('/content-viewer-screen', arguments: firstBookmark);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final currentDate = DateFormat(
      'EEEE d MMMM yyyy',
      'fr_FR',
    ).format(DateTime.now());

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: RefreshIndicator(
        onRefresh: _handleRefresh,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GreetingHeaderWidget(
                    studentName: studentData["name"] as String,
                    currentDate: currentDate,
                  ),
                  SizedBox(height: 2.h),
                  ProgressCardWidget(
                    overallProgress: studentData["overallProgress"] as int,
                    completedLessons: studentData["completedLessons"] as int,
                    totalLessons: studentData["totalLessons"] as int,
                    weeklyGoal: studentData["weeklyGoal"] as int,
                    weeklyProgress: studentData["weeklyProgress"] as int,
                    isRefreshing: _isRefreshing,
                  ),
                  SizedBox(height: 3.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Mes Matières', style: theme.textTheme.titleLarge),
                        TextButton(
                          onPressed: () {
                            Navigator.of(
                              context,
                              rootNavigator: true,
                            ).pushNamed('/subject-list-screen');
                          },
                          child: Text('Voir tout'),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 1.h),
                  SubjectGridWidget(
                    subjects: subjects,
                    onSubjectTap: _navigateToSubjectDetail,
                    onSubjectLongPress: _showSubjectQuickActions,
                  ),
                  SizedBox(height: 3.h),
                  AIAssistantPromptWidget(),
                  SizedBox(height: 10.h),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton:
          (studentData["bookmarkedLessons"] as List).isNotEmpty
          ? FloatingActionButton.extended(
              onPressed: _navigateToBookmarkedLesson,
              icon: CustomIconWidget(
                iconName: 'bookmark',
                color: theme.colorScheme.onPrimary,
                size: 24,
              ),
              label: Text('Leçons sauvegardées'),
            )
          : null,
    );
  }
}
