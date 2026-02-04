import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_icon_widget.dart';

/// Authentication screen for EduHive educational platform
/// Implements role-based login with student/teacher selection
/// Features biometric authentication and COPPA-compliant flows
class AuthenticationScreen extends StatefulWidget {
  const AuthenticationScreen({super.key});

  @override
  State<AuthenticationScreen> createState() => _AuthenticationScreenState();
}

class _AuthenticationScreenState extends State<AuthenticationScreen>
    with SingleTickerProviderStateMixin {
  // Controllers
  late TabController _tabController;
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final LocalAuthentication _localAuth = LocalAuthentication();

  // State variables
  bool _isPasswordVisible = false;
  bool _isLoading = false;
  String _errorMessage = '';
  final bool _rememberEmail = false;
  String _selectedRole = 'student';

  // Mock credentials for demonstration
  final Map<String, Map<String, String>> _mockCredentials = {
    'student': {'email': 'eleve@ecole.edu', 'password': 'Eleve123!'},
    'teacher': {'email': 'prof@ecole.edu', 'password': 'Prof123!'},
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        setState(() {
          _selectedRole = _tabController.index == 0 ? 'student' : 'teacher';
          _errorMessage = '';
          _emailController.clear();
          _passwordController.clear();
        });
      }
    });
    _loadSavedEmail();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  /// Load saved email from previous session
  Future<void> _loadSavedEmail() async {
    // In production, load from secure storage
    // For demo, we'll skip this
  }

  /// Validate email format with educational domain suggestions
  bool _validateEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  /// Validate password strength
  bool _validatePassword(String password) {
    return password.length >= 6;
  }

  /// Handle login with role-based authentication
  Future<void> _handleLogin() async {
    setState(() {
      _errorMessage = '';
      _isLoading = true;
    });

    // Validate inputs
    if (!_validateEmail(_emailController.text)) {
      setState(() {
        _errorMessage = 'Vérifie ton adresse email';
        _isLoading = false;
      });
      return;
    }

    if (!_validatePassword(_passwordController.text)) {
      setState(() {
        _errorMessage = 'Le mot de passe doit contenir au moins 6 caractères';
        _isLoading = false;
      });
      return;
    }

    // Simulate authentication delay
    await Future.delayed(const Duration(seconds: 1));

    // Check credentials
    final mockCreds = _mockCredentials[_selectedRole]!;
    if (_emailController.text == mockCreds['email'] &&
        _passwordController.text == mockCreds['password']) {
      // Success - navigate to appropriate home screen
      if (mounted) {
        // Gentle haptic feedback
        if (!kIsWeb) {
          // Haptic feedback would go here
        }

        // Navigate based on role
        final route = _selectedRole == 'student'
            ? '/student-home-screen'
            : '/teacher-home-screen';

        Navigator.of(context, rootNavigator: true).pushReplacementNamed(route);
      }
    } else {
      setState(() {
        _errorMessage = _selectedRole == 'student'
            ? 'Vérifie ton email et mot de passe'
            : 'Identifiants incorrects. Réessaye.';
        _isLoading = false;
      });
    }
  }

  /// Handle biometric authentication
  Future<void> _handleBiometricAuth() async {
    try {
      final canCheckBiometrics = await _localAuth.canCheckBiometrics;
      final isDeviceSupported = await _localAuth.isDeviceSupported();

      if (!canCheckBiometrics || !isDeviceSupported) {
        return;
      }

      final authenticated = await _localAuth.authenticate(
        localizedReason: 'Authentifie-toi pour accéder à EduHive',
      );

      if (authenticated && mounted) {
        // Auto-fill with saved credentials and login
        _emailController.text = _mockCredentials[_selectedRole]!['email']!;
        _passwordController.text =
            _mockCredentials[_selectedRole]!['password']!;
        await _handleLogin();
      }
    } catch (e) {
      // Silent fail - biometric is optional
    }
  }

  /// Navigate to forgot password flow
  void _handleForgotPassword() {
    // In production, navigate to password reset screen
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _selectedRole == 'student'
              ? 'Demande à ton professeur de réinitialiser ton mot de passe'
              : 'Un email de réinitialisation sera envoyé',
        ),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  /// Navigate to registration flow
  void _handleSignUp() {
    // In production, navigate to registration screen
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _selectedRole == 'student'
              ? 'Demande à ton professeur de créer ton compte'
              : 'Contacte l\'administrateur pour créer un compte enseignant',
        ),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: CustomAppBar(
        title: 'Connexion',
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 2.h),
              // App Logo
              _buildLogo(theme),
              SizedBox(height: 4.h),
              // Role Selection Tabs
              _buildRoleTabs(theme),
              SizedBox(height: 3.h),
              // Login Form
              _buildLoginForm(theme),
              SizedBox(height: 2.h),
              // Forgot Password Link
              _buildForgotPasswordLink(theme),
              SizedBox(height: 3.h),
              // Login Button
              _buildLoginButton(theme),
              SizedBox(height: 2.h),
              // Biometric Authentication Option
              if (!kIsWeb) _buildBiometricOption(theme),
              SizedBox(height: 3.h),
              // Sign Up Link
              _buildSignUpLink(theme),
              SizedBox(height: 2.h),
              // Error Message
              if (_errorMessage.isNotEmpty) _buildErrorMessage(theme),
            ],
          ),
        ),
      ),
    );
  }

  /// Build app logo with brand recognition
  Widget _buildLogo(ThemeData theme) {
    return Container(
      width: 30.w,
      height: 30.w,
      decoration: BoxDecoration(
        color: theme.colorScheme.primary.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: CustomIconWidget(
          iconName: 'school',
          size: 15.w,
          color: theme.colorScheme.primary,
        ),
      ),
    );
  }

  /// Build role selection tabs (Student/Teacher)
  Widget _buildRoleTabs(ThemeData theme) {
    return Container(
      height: 6.h,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.2),
        ),
      ),
      child: TabBar(
        controller: _tabController,
        tabs: const [
          Tab(text: 'Élève'),
          Tab(text: 'Professeur'),
        ],
        labelColor: theme.colorScheme.onPrimary,
        unselectedLabelColor: theme.colorScheme.onSurfaceVariant,
        indicator: BoxDecoration(
          color: theme.colorScheme.primary,
          borderRadius: BorderRadius.circular(10),
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: Colors.transparent,
        splashFactory: NoSplash.splashFactory,
        overlayColor: WidgetStateProperty.all(Colors.transparent),
        padding: const EdgeInsets.all(4),
      ),
    );
  }

  /// Build login form with email and password fields
  Widget _buildLoginForm(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Email Field
        Text('Email', style: theme.textTheme.titleSmall),
        SizedBox(height: 1.h),
        TextField(
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(
            hintText: _selectedRole == 'student'
                ? 'eleve@ecole.edu'
                : 'prof@ecole.edu',
            prefixIcon: Padding(
              padding: EdgeInsets.all(3.w),
              child: CustomIconWidget(
                iconName: 'email',
                size: 5.w,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          enabled: !_isLoading,
        ),
        SizedBox(height: 2.h),
        // Password Field
        Text('Mot de passe', style: theme.textTheme.titleSmall),
        SizedBox(height: 1.h),
        TextField(
          controller: _passwordController,
          obscureText: !_isPasswordVisible,
          decoration: InputDecoration(
            hintText: 'Entre ton mot de passe',
            prefixIcon: Padding(
              padding: EdgeInsets.all(3.w),
              child: CustomIconWidget(
                iconName: 'lock',
                size: 5.w,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            suffixIcon: IconButton(
              icon: CustomIconWidget(
                iconName: _isPasswordVisible ? 'visibility' : 'visibility_off',
                size: 5.w,
                color: theme.colorScheme.onSurfaceVariant,
              ),
              onPressed: () {
                setState(() {
                  _isPasswordVisible = !_isPasswordVisible;
                });
              },
            ),
          ),
          enabled: !_isLoading,
        ),
      ],
    );
  }

  /// Build forgot password link
  Widget _buildForgotPasswordLink(ThemeData theme) {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: _isLoading ? null : _handleForgotPassword,
        child: Text(
          'Mot de passe oublié?',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  /// Build login button with loading state
  Widget _buildLoginButton(ThemeData theme) {
    return SizedBox(
      width: double.infinity,
      height: 6.h,
      child: ElevatedButton(
        onPressed: _isLoading ? null : _handleLogin,
        child: _isLoading
            ? SizedBox(
                width: 5.w,
                height: 5.w,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    theme.colorScheme.onPrimary,
                  ),
                ),
              )
            : Text(
                'Se connecter',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.onPrimary,
                ),
              ),
      ),
    );
  }

  /// Build biometric authentication option
  Widget _buildBiometricOption(ThemeData theme) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: Divider(color: theme.colorScheme.outline)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 3.w),
              child: Text('ou', style: theme.textTheme.bodySmall),
            ),
            Expanded(child: Divider(color: theme.colorScheme.outline)),
          ],
        ),
        SizedBox(height: 2.h),
        OutlinedButton.icon(
          onPressed: _isLoading ? null : _handleBiometricAuth,
          icon: CustomIconWidget(
            iconName: 'fingerprint',
            size: 6.w,
            color: theme.colorScheme.primary,
          ),
          label: Text(
            'Authentification biométrique',
            style: theme.textTheme.titleSmall?.copyWith(
              color: theme.colorScheme.primary,
            ),
          ),
          style: OutlinedButton.styleFrom(
            minimumSize: Size(double.infinity, 6.h),
          ),
        ),
      ],
    );
  }

  /// Build sign up link
  Widget _buildSignUpLink(ThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('Nouveau sur EduHive? ', style: theme.textTheme.bodyMedium),
        TextButton(
          onPressed: _isLoading ? null : _handleSignUp,
          child: Text(
            'S\'inscrire',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  /// Build error message display
  Widget _buildErrorMessage(ThemeData theme) {
    return Container(
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: theme.colorScheme.error.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: theme.colorScheme.error.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        children: [
          CustomIconWidget(
            iconName: 'error_outline',
            size: 5.w,
            color: theme.colorScheme.error,
          ),
          SizedBox(width: 2.w),
          Expanded(
            child: Text(
              _errorMessage,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.error,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
