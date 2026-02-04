import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import './widgets/analytics_section_widget.dart';
import './widgets/create_lesson_card_widget.dart';
import './widgets/my_classes_section_widget.dart';
import './widgets/published_content_section_widget.dart';
import './widgets/quick_stats_card_widget.dart';
import './widgets/recent_activity_card_widget.dart';

/// Teacher Home Screen - Content management dashboard for educators
/// Implements bottom tab navigation with Home tab active
/// Features: Quick stats, lesson creation, student activity, content management
class TeacherHomeScreen extends StatefulWidget {
  const TeacherHomeScreen({super.key});

  @override
  State<TeacherHomeScreen> createState() => _TeacherHomeScreenState();
}

class _TeacherHomeScreenState extends State<TeacherHomeScreen> {
  bool _isRefreshing = false;
  
  // Mock teacher data
  final String teacherName = "Marie Dubois";
  final int totalStudents = 156;
  final int publishedLessons = 42;
  final double engagementRate = 87.5;
  
  // Mock recent activities
  final List<Map<String, dynamic>> recentActivities = [
{ "id": 1,
"type": "submission",
"studentName": "Lucas Martin",
"studentAvatar": "https://img.rocket.new/generatedImages/rocket_gen_img_1311bae8f-1763293463780.png",
"semanticLabel": "Profile photo of a young man with short brown hair wearing a blue shirt",
"action": "a soumis le devoir de Mathématiques",
"lessonTitle": "Équations du second degré",
"timestamp": DateTime.now().subtract(const Duration(minutes: 15)),
"status": "pending" },
{ "id": 2,
"type": "question",
"studentName": "Emma Petit",
"studentAvatar": "https://images.unsplash.com/photo-1600062457416-e53613bd60c7",
"semanticLabel": "Profile photo of a young woman with long blonde hair wearing glasses",
"action": "a posé une question sur",
"lessonTitle": "La photosynthèse",
"timestamp": DateTime.now().subtract(const Duration(hours: 1)),
"status": "new" },
{ "id": 3,
"type": "completion",
"studentName": "Thomas Bernard",
"studentAvatar": "https://images.unsplash.com/photo-1496691639088-eae2ac1fac14",
"semanticLabel": "Profile photo of a teenage boy with curly dark hair wearing a green t-shirt",
"action": "a terminé la leçon",
"lessonTitle": "La Révolution française",
"timestamp": DateTime.now().subtract(const Duration(hours: 2)),
"status": "completed" }
];
  
  // Mock popular lessons
  final List<Map<String, dynamic>> popularLessons = [
{ "id": 1,
"title": "Introduction à l'algèbre",
"subject": "Mathématiques",
"thumbnail": "https://images.unsplash.com/photo-1631047085941-a29e9730a7e6",
"semanticLabel": "Mathematical equations and formulas written on a blackboard with colorful chalk",
"views": 234,
"rating": 4.8,
"duration": "45 min" },
{ "id": 2,
"title": "Le système solaire",
"subject": "Sciences",
"thumbnail": "https://images.unsplash.com/photo-1684868623812-7a48f71d21b8",
"semanticLabel": "Colorful illustration of planets in the solar system against a dark space background",
"views": 189,
"rating": 4.9,
"duration": "30 min" },
{ "id": 3,
"title": "Grammaire française",
"subject": "Français",
"thumbnail": "https://img.rocket.new/generatedImages/rocket_gen_img_1166b6274-1765629110418.png",
"semanticLabel": "Open French grammar book with handwritten notes and a fountain pen on wooden desk",
"views": 167,
"rating": 4.7,
"duration": "25 min" }
];
  
  // Mock pending reviews
  final List<Map<String, dynamic>> pendingReviews = [
{ "id": 1,
"studentName": "Sophie Laurent",
"assignmentTitle": "Dissertation sur Molière",
"submittedDate": DateTime.now().subtract(const Duration(days: 1)),
"dueDate": DateTime.now().add(const Duration(days: 2)),
"priority": "high" },
{ "id": 2,
"studentName": "Antoine Moreau",
"assignmentTitle": "Exercices de trigonométrie",
"submittedDate": DateTime.now().subtract(const Duration(hours: 12)),
"dueDate": DateTime.now().add(const Duration(days: 3)),
"priority": "medium" }
];
  
  // Mock classes data
  final List<Map<String, dynamic>> myClasses = [
{ "id": 1,
"name": "Mathématiques - 3ème A",
"studentCount": 28,
"averageProgress": 76.5,
"color": const Color(0xFF4A90E2),
"nextLesson": DateTime.now().add(const Duration(hours: 2)),
"activeStudents": 24 },
{ "id": 2,
"name": "Sciences - 4ème B",
"studentCount": 32,
"averageProgress": 82.3,
"color": const Color(0xFF2ECC71),
"nextLesson": DateTime.now().add(const Duration(days: 1)),
"activeStudents": 30 },
{ "id": 3,
"name": "Histoire - 3ème C",
"studentCount": 25,
"averageProgress": 68.9,
"color": const Color(0xFFF39C12),
"nextLesson": DateTime.now().add(const Duration(hours: 5)),
"activeStudents": 22 }
];
  
  // Mock published content
  final List<Map<String, dynamic>> publishedContent = [
{ "id": 1,
"title": "Les fractions décimales",
"subject": "Mathématiques",
"thumbnail": "https://img.rocket.new/generatedImages/rocket_gen_img_1773efb64-1766828891160.png",
"semanticLabel": "Mathematical fraction symbols and decimal numbers written on white paper",
"views": 145,
"likes": 89,
"comments": 12,
"publishedDate": DateTime.now().subtract(const Duration(days: 5)),
"type": "video" },
{ "id": 2,
"title": "La cellule végétale",
"subject": "Sciences",
"thumbnail": "https://images.unsplash.com/photo-1586019117154-e0965c16a3ef",
"semanticLabel": "Microscopic view of green plant cells showing cell walls and chloroplasts",
"views": 198,
"likes": 124,
"comments": 18,
"publishedDate": DateTime.now().subtract(const Duration(days: 3)),
"type": "pdf" },
{ "id": 3,
"title": "Napoléon Bonaparte",
"subject": "Histoire",
"thumbnail": "https://img.rocket.new/generatedImages/rocket_gen_img_1256cb528-1765191988462.png",
"semanticLabel": "Historical painting of Napoleon Bonaparte in military uniform with bicorne hat",
"views": 167,
"likes": 95,
"comments": 15,
"publishedDate": DateTime.now().subtract(const Duration(days: 7)),
"type": "video" }
];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: CustomTeacherAppBar(
        teacherName: teacherName,
        actions: [
          IconButton(
            icon: CustomIconWidget(
              iconName: 'notifications_outlined',
              color: theme.colorScheme.onSurface,
              size: 24,
            ),
            onPressed: () {
              // Navigate to notifications
            },
            tooltip: 'Notifications',
          ),
          IconButton(
            icon: CustomIconWidget(
              iconName: 'settings_outlined',
              color: theme.colorScheme.onSurface,
              size: 24,
            ),
            onPressed: () {
              // Navigate to settings
            },
            tooltip: 'Paramètres',
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _handleRefresh,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Quick Stats Overview
              QuickStatsCardWidget(
                totalStudents: totalStudents,
                publishedLessons: publishedLessons,
                engagementRate: engagementRate,
              ),
              
              SizedBox(height: 2.h),
              
              // Create New Lesson Card
              CreateLessonCardWidget(
                onCreatePressed: _handleCreateLesson,
              ),
              
              SizedBox(height: 3.h),
              
              // Recent Activity Section
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Activité récente',
                      style: theme.textTheme.titleLarge,
                    ),
                    TextButton(
                      onPressed: () {
                        // View all activities
                      },
                      child: Text(
                        'Tout voir',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: 1.h),
              
              // Recent Activities Horizontal Scroll
              SizedBox(
                height: 20.h,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  itemCount: recentActivities.length,
                  separatorBuilder: (context, index) => SizedBox(width: 3.w),
                  itemBuilder: (context, index) {
                    return RecentActivityCardWidget(
                      activity: recentActivities[index],
                      onTap: () => _handleActivityTap(recentActivities[index]),
                    );
                  },
                ),
              ),
              
              SizedBox(height: 3.h),
              
              // My Classes Section
              MyClassesSectionWidget(
                classes: myClasses,
                onClassTap: _handleClassTap,
                onViewAllPressed: () {
                  // Navigate to all classes
                },
              ),
              
              SizedBox(height: 3.h),
              
              // Published Content Section
              PublishedContentSectionWidget(
                content: publishedContent,
                onContentTap: _handleContentTap,
                onEditPressed: _handleEditContent,
                onDuplicatePressed: _handleDuplicateContent,
                onArchivePressed: _handleArchiveContent,
                onAnalyticsPressed: _handleViewAnalytics,
                onViewAllPressed: () {
                  // Navigate to all content
                },
              ),
              
              SizedBox(height: 3.h),
              
              // Analytics Section
              AnalyticsSectionWidget(
                engagementRate: engagementRate,
                totalViews: 1247,
                averageRating: 4.7,
                completionRate: 78.5,
              ),
              
              SizedBox(height: 10.h), // Bottom padding for FAB
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _handleUploadContent,
        icon: CustomIconWidget(
          iconName: 'upload_file',
          color: theme.colorScheme.onPrimary,
          size: 24,
        ),
        label: Text(
          'Télécharger',
          style: theme.textTheme.labelLarge?.copyWith(
            color: theme.colorScheme.onPrimary,
          ),
        ),
        tooltip: 'Télécharger du contenu',
      ),
    );
  }
  
  Future<void> _handleRefresh() async {
    setState(() {
      _isRefreshing = true;
    });
    
    // Simulate refresh delay
    await Future.delayed(const Duration(seconds: 1));
    
    setState(() {
      _isRefreshing = false;
    });
    
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Tableau de bord mis à jour',
            style: Theme.of(context).snackBarTheme.contentTextStyle,
          ),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }
  
  void _handleCreateLesson() {
    // Navigate to lesson creation screen
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => _buildCreateLessonModal(),
    );
  }
  
  void _handleUploadContent() {
    // Show upload options
    showModalBottomSheet(
      context: context,
      builder: (context) => _buildUploadOptionsModal(),
    );
  }
  
  void _handleActivityTap(Map<String, dynamic> activity) {
    // Navigate to activity detail or take action
    final type = activity['type'] as String;
    
    if (type == 'submission') {
      // Navigate to review submission
    } else if (type == 'question') {
      // Navigate to answer question
    } else if (type == 'completion') {
      // View student progress
    }
  }
  
  void _handleClassTap(Map<String, dynamic> classData) {
    // Navigate to class detail screen
    Navigator.of(context, rootNavigator: true).pushNamed(
      '/subject-detail-screen',
      arguments: classData,
    );
  }
  
  void _handleContentTap(Map<String, dynamic> content) {
    // Navigate to content viewer
    Navigator.of(context, rootNavigator: true).pushNamed(
      '/content-viewer-screen',
      arguments: content,
    );
  }
  
  void _handleEditContent(Map<String, dynamic> content) {
    // Navigate to edit content screen
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Modification de "${content['title']}"',
          style: Theme.of(context).snackBarTheme.contentTextStyle,
        ),
      ),
    );
  }
  
  void _handleDuplicateContent(Map<String, dynamic> content) {
    // Duplicate content
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Contenu dupliqué: "${content['title']}"',
          style: Theme.of(context).snackBarTheme.contentTextStyle,
        ),
      ),
    );
  }
  
  void _handleArchiveContent(Map<String, dynamic> content) {
    // Archive content
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Archiver le contenu',
          style: Theme.of(context).dialogTheme.titleTextStyle,
        ),
        content: Text(
          'Êtes-vous sûr de vouloir archiver "${content['title']}" ?',
          style: Theme.of(context).dialogTheme.contentTextStyle,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Contenu archivé',
                    style: Theme.of(context).snackBarTheme.contentTextStyle,
                  ),
                ),
              );
            },
            child: const Text('Archiver'),
          ),
        ],
      ),
    );
  }
  
  void _handleViewAnalytics(Map<String, dynamic> content) {
    // Show analytics modal
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => _buildAnalyticsModal(content),
    );
  }
  
  Widget _buildCreateLessonModal() {
    final theme = Theme.of(context);
    
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: theme.bottomSheetTheme.backgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 10.w,
              height: 0.5.h,
              decoration: BoxDecoration(
                color: theme.colorScheme.outline,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            'Créer une nouvelle leçon',
            style: theme.textTheme.titleLarge,
          ),
          SizedBox(height: 3.h),
          ListTile(
            leading: CustomIconWidget(
              iconName: 'video_library',
              color: theme.colorScheme.primary,
              size: 28,
            ),
            title: Text(
              'Leçon vidéo',
              style: theme.textTheme.titleMedium,
            ),
            subtitle: Text(
              'Créer une leçon avec du contenu vidéo',
              style: theme.textTheme.bodySmall,
            ),
            onTap: () {
              Navigator.pop(context);
              // Navigate to video lesson creation
            },
          ),
          ListTile(
            leading: CustomIconWidget(
              iconName: 'picture_as_pdf',
              color: theme.colorScheme.secondary,
              size: 28,
            ),
            title: Text(
              'Document PDF',
              style: theme.textTheme.titleMedium,
            ),
            subtitle: Text(
              'Télécharger un document PDF',
              style: theme.textTheme.bodySmall,
            ),
            onTap: () {
              Navigator.pop(context);
              // Navigate to PDF upload
            },
          ),
          ListTile(
            leading: CustomIconWidget(
              iconName: 'quiz',
              color: theme.colorScheme.tertiary,
              size: 28,
            ),
            title: Text(
              'Quiz interactif',
              style: theme.textTheme.titleMedium,
            ),
            subtitle: Text(
              'Créer un quiz pour tester les connaissances',
              style: theme.textTheme.bodySmall,
            ),
            onTap: () {
              Navigator.pop(context);
              // Navigate to quiz creation
            },
          ),
          SizedBox(height: 2.h),
        ],
      ),
    );
  }
  
  Widget _buildUploadOptionsModal() {
    final theme = Theme.of(context);
    
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: theme.bottomSheetTheme.backgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 10.w,
              height: 0.5.h,
              decoration: BoxDecoration(
                color: theme.colorScheme.outline,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            'Télécharger du contenu',
            style: theme.textTheme.titleLarge,
          ),
          SizedBox(height: 3.h),
          ListTile(
            leading: CustomIconWidget(
              iconName: 'camera_alt',
              color: theme.colorScheme.primary,
              size: 28,
            ),
            title: Text(
              'Prendre une photo',
              style: theme.textTheme.titleMedium,
            ),
            onTap: () {
              Navigator.pop(context);
              // Open camera
            },
          ),
          ListTile(
            leading: CustomIconWidget(
              iconName: 'photo_library',
              color: theme.colorScheme.secondary,
              size: 28,
            ),
            title: Text(
              'Choisir depuis la galerie',
              style: theme.textTheme.titleMedium,
            ),
            onTap: () {
              Navigator.pop(context);
              // Open gallery
            },
          ),
          ListTile(
            leading: CustomIconWidget(
              iconName: 'folder_open',
              color: theme.colorScheme.tertiary,
              size: 28,
            ),
            title: Text(
              'Parcourir les fichiers',
              style: theme.textTheme.titleMedium,
            ),
            onTap: () {
              Navigator.pop(context);
              // Open file picker
            },
          ),
          SizedBox(height: 2.h),
        ],
      ),
    );
  }
  
  Widget _buildAnalyticsModal(Map<String, dynamic> content) {
    final theme = Theme.of(context);
    
    return Container(
      height: 70.h,
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: theme.bottomSheetTheme.backgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 10.w,
              height: 0.5.h,
              decoration: BoxDecoration(
                color: theme.colorScheme.outline,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            'Analyses: ${content['title']}',
            style: theme.textTheme.titleLarge,
          ),
          SizedBox(height: 3.h),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildAnalyticsStat(
                    'Vues totales',
                    '${content['views']}',
                    Icons.visibility,
                    theme.colorScheme.primary,
                  ),
                  SizedBox(height: 2.h),
                  _buildAnalyticsStat(
                    'J\'aime',
                    '${content['likes']}',
                    Icons.thumb_up,
                    theme.colorScheme.secondary,
                  ),
                  SizedBox(height: 2.h),
                  _buildAnalyticsStat(
                    'Commentaires',
                    '${content['comments']}',
                    Icons.comment,
                    theme.colorScheme.tertiary,
                  ),
                  SizedBox(height: 2.h),
                  _buildAnalyticsStat(
                    'Taux d\'engagement',
                    '${(((content['likes'] as int) + (content['comments'] as int)) / (content['views'] as int) * 100).toStringAsFixed(1)}%',
                    Icons.trending_up,
                    AppTheme.successGreen,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildAnalyticsStat(String label, String value, IconData icon, Color color) {
    final theme = Theme.of(context);
    
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(3.w),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: color,
              size: 24,
            ),
          ),
          SizedBox(width: 4.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.bodySmall,
                ),
                SizedBox(height: 0.5.h),
                Text(
                  value,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: color,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}