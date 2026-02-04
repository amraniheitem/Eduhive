import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/filter_bottom_sheet_widget.dart';
import './widgets/module_section_widget.dart';
import './widgets/progress_summary_card_widget.dart';
import './widgets/subject_header_widget.dart';

/// Subject Detail Screen displaying comprehensive lesson library with progress tracking
class SubjectDetailScreen extends StatefulWidget {
  const SubjectDetailScreen({super.key});

  @override
  State<SubjectDetailScreen> createState() => _SubjectDetailScreenState();
}

class _SubjectDetailScreenState extends State<SubjectDetailScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;
  String _searchQuery = '';
  Map<String, dynamic> _filters = {
    'contentType': 'Tous',
    'difficulty': 'Tous',
    'status': 'Tous',
  };

  // Mock data for subject details
  final Map<String, dynamic> _subjectData = {
    'name': 'Mathématiques',
    'icon': 'calculate',
    'color': AppTheme.primaryBlue,
    'progress': 68.0,
    'lessonsCompleted': 12,
    'totalLessons': 18,
    'timeSpent': '8h 30m',
    'badgesEarned': 5,
    'modules': [
      {
        'id': 1,
        'title': 'Module 1: Algèbre de base',
        'lessons': [
          {
            'id': 1,
            'title': 'Introduction aux équations linéaires',
            'thumbnail':
                'https://images.unsplash.com/photo-1631047085941-a29e9730a7e6',
            'thumbnailLabel':
                'Tableau noir avec équations mathématiques écrites à la craie blanche',
            'duration': '15 min',
            'contentType': 'video',
            'difficulty': 'Facile',
            'progress': 100.0,
          },
          {
            'id': 2,
            'title': 'Résolution d\'équations du premier degré',
            'thumbnail':
                'https://images.unsplash.com/photo-1509228468518-180dd4864904?w=800',
            'thumbnailLabel':
                'Cahier ouvert avec formules mathématiques et graphiques',
            'duration': '20 min',
            'contentType': 'video',
            'difficulty': 'Moyen',
            'progress': 75.0,
          },
          {
            'id': 3,
            'title': 'Exercices pratiques - Équations',
            'thumbnail':
                'https://images.unsplash.com/photo-1596495577886-d920f1fb7238?w=800',
            'thumbnailLabel':
                'Feuille d\'exercices mathématiques avec stylo et calculatrice',
            'duration': '12 pages',
            'contentType': 'pdf',
            'difficulty': 'Moyen',
            'progress': 50.0,
          },
        ],
      },
      {
        'id': 2,
        'title': 'Module 2: Géométrie',
        'lessons': [
          {
            'id': 4,
            'title': 'Les triangles et leurs propriétés',
            'thumbnail':
                'https://img.rocket.new/generatedImages/rocket_gen_img_1c5cfded3-1767524109832.png',
            'thumbnailLabel': 'Formes géométriques colorées sur fond blanc',
            'duration': '18 min',
            'contentType': 'video',
            'difficulty': 'Facile',
            'progress': 100.0,
          },
          {
            'id': 5,
            'title': 'Théorème de Pythagore',
            'thumbnail':
                'https://img.rocket.new/generatedImages/rocket_gen_img_1abe89ea6-1764730174545.png',
            'thumbnailLabel':
                'Diagramme du théorème de Pythagore dessiné sur papier',
            'duration': '22 min',
            'contentType': 'video',
            'difficulty': 'Difficile',
            'progress': 30.0,
          },
          {
            'id': 6,
            'title': 'Calcul d\'aires et périmètres',
            'thumbnail':
                'https://images.unsplash.com/photo-1518133835878-5a93cc3f89e5?w=800',
            'thumbnailLabel':
                'Règle et compas sur papier millimétré avec dessins géométriques',
            'duration': '15 pages',
            'contentType': 'pdf',
            'difficulty': 'Moyen',
            'progress': 0.0,
          },
        ],
      },
      {
        'id': 3,
        'title': 'Module 3: Statistiques',
        'lessons': [
          {
            'id': 7,
            'title': 'Introduction aux statistiques',
            'thumbnail':
                'https://images.unsplash.com/photo-1551288049-bebda4e38f71?w=800',
            'thumbnailLabel':
                'Graphiques et diagrammes statistiques sur écran d\'ordinateur',
            'duration': '16 min',
            'contentType': 'video',
            'difficulty': 'Facile',
            'progress': 100.0,
          },
          {
            'id': 8,
            'title': 'Moyenne, médiane et mode',
            'thumbnail':
                'https://images.unsplash.com/photo-1720414574217-0ca97f7f1502',
            'thumbnailLabel': 'Tableau de données avec calculatrice et stylo',
            'duration': '19 min',
            'contentType': 'video',
            'difficulty': 'Moyen',
            'progress': 60.0,
          },
        ],
      },
    ],
  };

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> _getFilteredModules() {
    final modules = _subjectData['modules'] as List<Map<String, dynamic>>;

    return modules
        .map((module) {
          final lessons = module['lessons'] as List<Map<String, dynamic>>;
          final filteredLessons = lessons.where((lesson) {
            // Search filter
            if (_searchQuery.isNotEmpty) {
              final title = (lesson['title'] as String).toLowerCase();
              if (!title.contains(_searchQuery.toLowerCase())) {
                return false;
              }
            }

            // Content type filter
            if (_filters['contentType'] != 'Tous') {
              final contentType = lesson['contentType'] as String;
              if (contentType.toLowerCase() !=
                  _filters['contentType']!.toLowerCase()) {
                return false;
              }
            }

            // Difficulty filter
            if (_filters['difficulty'] != 'Tous') {
              final difficulty = lesson['difficulty'] as String;
              if (difficulty != _filters['difficulty']) {
                return false;
              }
            }

            // Status filter
            if (_filters['status'] != 'Tous') {
              final progress = lesson['progress'] as double;
              final status = _filters['status'] as String;

              if (status == 'Terminé' && progress < 100.0) return false;
              if (status == 'En cours' &&
                  (progress == 0.0 || progress >= 100.0)) {
                return false;
              }
              if (status == 'Non commencé' && progress > 0.0) return false;
            }

            return true;
          }).toList();

          return {...module, 'lessons': filteredLessons};
        })
        .where((module) => (module['lessons'] as List).isNotEmpty)
        .toList();
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => FilterBottomSheetWidget(
        currentFilters: _filters,
        onApplyFilters: (filters) {
          setState(() => _filters = filters);
        },
      ),
    );
  }

  void _showLessonActions(Map<String, dynamic> lesson) {
    final theme = Theme.of(context);

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: EdgeInsets.all(4.w),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: CustomIconWidget(
                iconName: 'download',
                color: theme.colorScheme.primary,
                size: 6.w,
              ),
              title: Text('Télécharger pour hors ligne'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Téléchargement de la leçon...')),
                );
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'favorite_border',
                color: theme.colorScheme.primary,
                size: 6.w,
              ),
              title: Text('Ajouter aux favoris'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text('Ajouté aux favoris')));
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'share',
                color: theme.colorScheme.primary,
                size: 6.w,
              ),
              title: Text('Partager avec des camarades'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Options de partage ouvertes')),
                );
              },
            ),
            SizedBox(height: 2.h),
          ],
        ),
      ),
    );
  }

  void _navigateToContentViewer(Map<String, dynamic> lesson) {
    Navigator.of(
      context,
      rootNavigator: true,
    ).pushNamed('/content-viewer-screen', arguments: lesson);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filteredModules = _getFilteredModules();

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            await Future.delayed(Duration(seconds: 1));
            setState(() {});
          },
          child: CustomScrollView(
            slivers: [
              // App bar with back button and search
              SliverAppBar(
                floating: true,
                pinned: true,
                backgroundColor: theme.appBarTheme.backgroundColor,
                leading: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: CustomIconWidget(
                    iconName: 'arrow_back',
                    color: theme.appBarTheme.foregroundColor!,
                    size: 6.w,
                  ),
                ),
                title: _isSearching
                    ? TextField(
                        controller: _searchController,
                        autofocus: true,
                        decoration: InputDecoration(
                          hintText: 'Rechercher une leçon...',
                          border: InputBorder.none,
                          hintStyle: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        style: theme.textTheme.bodyMedium,
                        onChanged: (value) =>
                            setState(() => _searchQuery = value),
                      )
                    : Text(
                        _subjectData['name'] as String,
                        style: theme.appBarTheme.titleTextStyle,
                      ),
                actions: [
                  IconButton(
                    onPressed: () {
                      setState(() {
                        _isSearching = !_isSearching;
                        if (!_isSearching) {
                          _searchController.clear();
                          _searchQuery = '';
                        }
                      });
                    },
                    icon: CustomIconWidget(
                      iconName: _isSearching ? 'close' : 'search',
                      color: theme.appBarTheme.foregroundColor!,
                      size: 6.w,
                    ),
                  ),
                ],
              ),
              // Subject header
              SliverToBoxAdapter(
                child: SubjectHeaderWidget(
                  subjectName: _subjectData['name'] as String,
                  subjectIcon: _subjectData['icon'] as String,
                  subjectColor: _subjectData['color'] as Color,
                  progressPercentage: _subjectData['progress'] as double,
                ),
              ),
              // Progress summary card
              SliverToBoxAdapter(
                child: ProgressSummaryCardWidget(
                  lessonsCompleted: _subjectData['lessonsCompleted'] as int,
                  totalLessons: _subjectData['totalLessons'] as int,
                  timeSpent: _subjectData['timeSpent'] as String,
                  badgesEarned: _subjectData['badgesEarned'] as int,
                ),
              ),
              // Filter button
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Leçons',
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: theme.colorScheme.onSurface,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      OutlinedButton.icon(
                        onPressed: _showFilterBottomSheet,
                        icon: CustomIconWidget(
                          iconName: 'filter_list',
                          color: theme.colorScheme.primary,
                          size: 5.w,
                        ),
                        label: Text('Filtrer'),
                      ),
                    ],
                  ),
                ),
              ),
              // Module sections with lessons
              if (filteredModules.isEmpty)
                SliverFillRemaining(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomIconWidget(
                          iconName: 'search_off',
                          color: theme.colorScheme.onSurfaceVariant,
                          size: 15.w,
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          'Aucune leçon trouvée',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        SizedBox(height: 1.h),
                        Text(
                          'Essayez de modifier vos filtres',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final module = filteredModules[index];
                    return ModuleSectionWidget(
                      module: module,
                      onLessonTap: _navigateToContentViewer,
                      onLessonLongPress: _showLessonActions,
                    );
                  }, childCount: filteredModules.length),
                ),
              // Bottom spacing
              SliverToBoxAdapter(child: SizedBox(height: 4.h)),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showFilterBottomSheet,
        icon: CustomIconWidget(
          iconName: 'tune',
          color: theme.floatingActionButtonTheme.foregroundColor!,
          size: 6.w,
        ),
        label: Text('Filtres'),
      ),
    );
  }
}
