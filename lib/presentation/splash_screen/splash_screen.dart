import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/animated_logo_widget.dart';
import './widgets/gradient_background_widget.dart';
import './widgets/loading_animation_widget.dart';

/// Splash Screen for EduHive educational mobile application
/// Provides branded app launch experience while initializing core services
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _isInitializing = true;
  bool _hasError = false;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  /// Initialize app and determine navigation path
  Future<void> _initializeApp() async {
    try {
      // Set system UI overlay style
      SystemChrome.setSystemUIOverlayStyle(
        SystemUiOverlayStyle(
          statusBarColor: Theme.of(context).colorScheme.primary,
          statusBarIconBrightness: Brightness.light,
        ),
      );

      // Simulate initialization tasks
      await Future.wait([
        _checkAuthentication(),
        _loadUserPreferences(),
        _fetchCachedContent(),
        _prepareOfflineData(),
        Future.delayed(const Duration(seconds: 2)),
      ]);

      if (mounted) {
        _navigateToNextScreen();
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _hasError = true;
          _errorMessage = 'Erreur d\'initialisation. Veuillez réessayer.';
        });
      }
    }
  }

  /// Check authentication status
  Future<void> _checkAuthentication() async {
    await Future.delayed(const Duration(milliseconds: 500));
    // TODO: Implement actual authentication check
  }

  /// Load user preferences
  Future<void> _loadUserPreferences() async {
    await Future.delayed(const Duration(milliseconds: 300));
    // TODO: Implement preferences loading
  }

  /// Fetch cached educational content
  Future<void> _fetchCachedContent() async {
    await Future.delayed(const Duration(milliseconds: 400));
    // TODO: Implement content fetching
  }

  /// Prepare offline lesson data
  Future<void> _prepareOfflineData() async {
    await Future.delayed(const Duration(milliseconds: 600));
    // TODO: Implement offline data preparation
  }

  /// Navigate to appropriate screen based on authentication status
  void _navigateToNextScreen() {
    // Mock authentication check - in production, check actual auth state
    final bool isAuthenticated = false;
    final bool isNewUser = true;

    String nextRoute;
    if (isAuthenticated) {
      // Determine user role and navigate to appropriate home
      final bool isStudent = true; // Mock role check
      nextRoute = isStudent ? '/student-home-screen' : '/teacher-home-screen';
    } else if (isNewUser) {
      // Navigate to onboarding/authentication
      nextRoute = '/authentication-screen';
    } else {
      // Navigate to login
      nextRoute = '/authentication-screen';
    }

    Navigator.of(context, rootNavigator: true).pushReplacementNamed(nextRoute);
  }

  /// Retry initialization after error
  void _retryInitialization() {
    setState(() {
      _hasError = false;
      _isInitializing = true;
    });
    _initializeApp();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Stack(
        children: [
          // Gradient background
          const GradientBackgroundWidget(),

          // Main content
          SafeArea(
            child: _hasError
                ? _buildErrorView(theme)
                : _buildLoadingView(theme),
          ),
        ],
      ),
    );
  }

  /// Build loading view with animations
  Widget _buildLoadingView(ThemeData theme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Animated logo
          const AnimatedLogoWidget(),

          SizedBox(height: 8.h),

          // Loading animation
          const LoadingAnimationWidget(),

          SizedBox(height: 4.h),

          // Loading text
          Text(
            'Chargement...',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.surface,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  /// Build error view with retry option
  Widget _buildErrorView(ThemeData theme) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 8.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Error icon
            CustomIconWidget(
              iconName: 'error_outline',
              color: theme.colorScheme.error,
              size: 20.w,
            ),

            SizedBox(height: 4.h),

            // Error message
            Text(
              _errorMessage,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.surface,
              ),
            ),

            SizedBox(height: 4.h),

            // Retry button
            ElevatedButton(
              onPressed: _retryInitialization,
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.colorScheme.surface,
                foregroundColor: theme.colorScheme.primary,
                minimumSize: Size(40.w, 6.h),
              ),
              child: Text(
                'Réessayer',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
