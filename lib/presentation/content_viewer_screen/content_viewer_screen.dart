import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/comment_section_widget.dart';
import './widgets/lesson_details_panel.dart';
import './widgets/pdf_viewer_widget.dart';
import './widgets/rating_widget.dart';
import './widgets/video_player_widget.dart';

/// Content Viewer Screen - Immersive lesson experience with video/PDF support
class ContentViewerScreen extends StatefulWidget {
  const ContentViewerScreen({super.key});

  @override
  State<ContentViewerScreen> createState() => _ContentViewerScreenState();
}

class _ContentViewerScreenState extends State<ContentViewerScreen> {
  // Mock data for lesson content
  final Map<String, dynamic> _lessonData = {
    "id": 1,
    "title": "Introduction aux Équations Linéaires",
    "subject": "Mathématiques",
    "type": "video",
    "contentUrl": "https://example.com/lesson-video.mp4",
    "pdfUrl":
        "https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf",
    "description":
        "Cette leçon couvre les concepts fondamentaux des équations linéaires, y compris la résolution d'équations à une variable et la représentation graphique des solutions.",
    "duration": "15 min",
    "progress": 0.0,
    "isBookmarked": false,
    "isCompleted": false,
    "objectives": [
      "Comprendre la structure des équations linéaires",
      "Résoudre des équations à une variable",
      "Représenter graphiquement les solutions",
      "Appliquer les équations dans des problèmes réels",
    ],
    "resources": [
      {
        "title": "Guide de référence PDF",
        "description": "Formules et exemples",
        "type": "pdf",
        "url": "https://example.com/reference.pdf",
      },
      {
        "title": "Exercices pratiques",
        "description": "10 problèmes à résoudre",
        "type": "link",
        "url": "https://example.com/exercises",
      },
    ],
    "rating": 4.5,
    "totalRatings": 128,
  };

  final List<Map<String, dynamic>> _comments = [
    {
      "userName": "Sophie Martin",
      "userAvatar":
          "https://img.rocket.new/generatedImages/rocket_gen_img_186cc6ec4-1767975175358.png",
      "text": "Excellente explication! Les exemples sont très clairs.",
      "timestamp": "Il y a 2 heures",
      "likes": 12,
    },
    {
      "userName": "Lucas Dubois",
      "userAvatar":
          "https://img.rocket.new/generatedImages/rocket_gen_img_15758f34c-1764692535030.png",
      "text": "J'ai enfin compris les équations linéaires grâce à cette leçon.",
      "timestamp": "Il y a 5 heures",
      "likes": 8,
    },
    {
      "userName": "Emma Bernard",
      "userAvatar":
          "https://img.rocket.new/generatedImages/rocket_gen_img_1aa193fd3-1765536177577.png",
      "text": "Pourriez-vous ajouter plus d'exercices pratiques?",
      "timestamp": "Il y a 1 jour",
      "likes": 5,
    },
  ];

  bool _showDetailsPanel = false;
  bool _isBookmarked = false;
  bool _isCompleted = false;
  double _progress = 0.0;
  String _contentType = "video";

  @override
  void initState() {
    super.initState();
    _isBookmarked = _lessonData['isBookmarked'] as bool;
    _isCompleted = _lessonData['isCompleted'] as bool;
    _progress = _lessonData['progress'] as double;
    _contentType = _lessonData['type'] as String;
  }

  void _toggleBookmark() {
    setState(() {
      _isBookmarked = !_isBookmarked;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isBookmarked ? 'Ajouté aux favoris' : 'Retiré des favoris',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _toggleCompletion() {
    setState(() {
      _isCompleted = !_isCompleted;
      _progress = _isCompleted ? 1.0 : 0.0;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isCompleted
              ? 'Leçon marquée comme terminée'
              : 'Leçon marquée comme non terminée',
        ),
        duration: const Duration(seconds: 2),
        backgroundColor: _isCompleted ? AppTheme.successGreen : null,
      ),
    );
  }

  void _addComment(String text) {
    setState(() {
      _comments.insert(0, {
        "userName": "Vous",
        "userAvatar":
            "https://cdn.pixabay.com/photo/2015/03/04/22/35/avatar-659652_640.png",
        "text": text,
        "timestamp": "À l'instant",
        "likes": 0,
      });
    });
  }

  void _submitRating(double rating, String feedback) {
    setState(() {
      _lessonData['rating'] = rating;
    });
  }

  void _navigateToPreviousLesson() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Navigation vers la leçon précédente')),
    );
  }

  void _navigateToNextLesson() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Navigation vers la leçon suivante')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(_lessonData['title'] as String),
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: CustomIconWidget(
            iconName: 'arrow_back',
            color: theme.appBarTheme.foregroundColor!,
            size: 6.w,
          ),
        ),
        actions: [
          IconButton(
            onPressed: _toggleBookmark,
            icon: CustomIconWidget(
              iconName: _isBookmarked ? 'bookmark' : 'bookmark_border',
              color: _isBookmarked
                  ? AppTheme.warningOrange
                  : theme.appBarTheme.foregroundColor!,
              size: 6.w,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: CustomIconWidget(
              iconName: 'share',
              color: theme.appBarTheme.foregroundColor!,
              size: 6.w,
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Content viewer (Video or PDF)
                _contentType == "video"
                    ? VideoPlayerWidget(
                        videoUrl: _lessonData['contentUrl'] as String,
                        onComplete: () {
                          setState(() {
                            _isCompleted = true;
                            _progress = 1.0;
                          });
                        },
                      )
                    : PdfViewerWidget(pdfUrl: _lessonData['pdfUrl'] as String),

                // Bottom overlay with progress and controls
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(4.w),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    boxShadow: [
                      BoxShadow(
                        color: theme.colorScheme.shadow,
                        blurRadius: 4,
                        offset: const Offset(0, -2),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Progress bar
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Progression',
                                      style: theme.textTheme.bodyMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight.w600,
                                          ),
                                    ),
                                    Text(
                                      '${(_progress * 100).toInt()}%',
                                      style: theme.textTheme.bodyMedium
                                          ?.copyWith(
                                            color: theme.colorScheme.primary,
                                            fontWeight: FontWeight.w600,
                                          ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 1.h),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(4),
                                  child: LinearProgressIndicator(
                                    value: _progress,
                                    minHeight: 1.h,
                                    backgroundColor: theme.colorScheme.outline
                                        .withValues(alpha: 0.2),
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      theme.colorScheme.primary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 4.w),
                          Checkbox(
                            value: _isCompleted,
                            onChanged: (value) {
                              _toggleCompletion();
                            },
                          ),
                        ],
                      ),

                      SizedBox(height: 2.h),

                      // Action buttons
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {
                                setState(() {
                                  _showDetailsPanel = true;
                                });
                              },
                              icon: CustomIconWidget(
                                iconName: 'info_outline',
                                color: theme.colorScheme.primary,
                                size: 5.w,
                              ),
                              label: Text('Détails'),
                            ),
                          ),
                          SizedBox(width: 2.w),
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {
                                setState(() {
                                  _contentType = _contentType == "video"
                                      ? "pdf"
                                      : "video";
                                });
                              },
                              icon: CustomIconWidget(
                                iconName: _contentType == "video"
                                    ? 'picture_as_pdf'
                                    : 'play_circle_outline',
                                color: theme.colorScheme.primary,
                                size: 5.w,
                              ),
                              label: Text(
                                _contentType == "video" ? 'PDF' : 'Vidéo',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Navigation arrows
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      OutlinedButton.icon(
                        onPressed: _navigateToPreviousLesson,
                        icon: CustomIconWidget(
                          iconName: 'arrow_back',
                          color: theme.colorScheme.primary,
                          size: 5.w,
                        ),
                        label: Text('Précédent'),
                      ),
                      OutlinedButton.icon(
                        onPressed: _navigateToNextLesson,
                        icon: CustomIconWidget(
                          iconName: 'arrow_forward',
                          color: theme.colorScheme.primary,
                          size: 5.w,
                        ),
                        label: Text('Suivant'),
                      ),
                    ],
                  ),
                ),

                // Rating section
                Padding(
                  padding: EdgeInsets.all(4.w),
                  child: RatingWidget(
                    currentRating: _lessonData['rating'] as double,
                    onSubmitRating: _submitRating,
                  ),
                ),

                // Comment section
                CommentSectionWidget(
                  comments: _comments,
                  onAddComment: _addComment,
                ),

                SizedBox(height: 4.h),
              ],
            ),
          ),

          // Lesson details panel overlay
          if (_showDetailsPanel)
            Positioned.fill(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _showDetailsPanel = false;
                  });
                },
                child: Container(color: Colors.black.withValues(alpha: 0.5)),
              ),
            ),

          if (_showDetailsPanel)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: LessonDetailsPanel(
                lessonData: _lessonData,
                onClose: () {
                  setState(() {
                    _showDetailsPanel = false;
                  });
                },
              ),
            ),
        ],
      ),
    );
  }
}
