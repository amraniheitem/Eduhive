import 'package:flutter/material.dart';
import '../presentation/content_viewer_screen/content_viewer_screen.dart';
import '../presentation/splash_screen/splash_screen.dart';
import '../presentation/subject_detaille_screen/subject_detail_screen.dart';
import '../presentation/teacher_home_screen/teacher_home_screen.dart';
import '../presentation/student_home_screen/student_home_screen.dart';
import '../presentation/authentification_screen/authentification_screen.dart';

class AppRoutes {
  static const String initial = '/';
  static const String contentViewer = '/content-viewer-screen';
  static const String splash = '/splash-screen';
  static const String subjectDetail = '/subject-detail-screen';
  static const String teacherHome = '/teacher-home-screen';
  static const String studentHome = '/student-home-screen';
  static const String authentication = '/authentication-screen';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const SplashScreen(),
    contentViewer: (context) => const ContentViewerScreen(),
    splash: (context) => const SplashScreen(),
    subjectDetail: (context) => const SubjectDetailScreen(),
    teacherHome: (context) => const TeacherHomeScreen(),
    studentHome: (context) => const StudentHomeScreen(),
    authentication: (context) => const AuthenticationScreen(),
  };
}
