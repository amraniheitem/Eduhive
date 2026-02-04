import 'package:flutter/material.dart';

/// Custom bottom navigation bar widget for educational mobile app.
/// Implements Bottom-Heavy Primary Actions pattern with thumb-reachable zones.
///
/// Features:
/// - Role-based navigation (Home, Chat, AI Assistant, Profile)
/// - 56dp touch targets for younger users
/// - Smooth 200ms transitions
/// - Platform-consistent design with educational customization
class CustomBottomBar extends StatelessWidget {
  /// Current selected index
  final int currentIndex;

  /// Callback when navigation item is tapped
  final Function(int) onTap;

  const CustomBottomBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: theme.bottomNavigationBarTheme.backgroundColor,
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow,
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: onTap,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          elevation: 0,
          selectedItemColor: theme.bottomNavigationBarTheme.selectedItemColor,
          unselectedItemColor:
              theme.bottomNavigationBarTheme.unselectedItemColor,
          selectedLabelStyle: theme.bottomNavigationBarTheme.selectedLabelStyle,
          unselectedLabelStyle:
              theme.bottomNavigationBarTheme.unselectedLabelStyle,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          items: [
            BottomNavigationBarItem(
              icon: _buildIcon(Icons.home_outlined, false),
              activeIcon: _buildIcon(Icons.home, true),
              label: 'Home',
              tooltip: 'Home Dashboard',
            ),
            BottomNavigationBarItem(
              icon: _buildIcon(Icons.chat_bubble_outline, false),
              activeIcon: _buildIcon(Icons.chat_bubble, true),
              label: 'Chat',
              tooltip: 'Educational Chat',
            ),
            BottomNavigationBarItem(
              icon: _buildIcon(Icons.psychology_outlined, false),
              activeIcon: _buildIcon(Icons.psychology, true),
              label: 'AI Assistant',
              tooltip: 'AI Learning Assistant',
            ),
            BottomNavigationBarItem(
              icon: _buildIcon(Icons.person_outline, false),
              activeIcon: _buildIcon(Icons.person, true),
              label: 'Profile',
              tooltip: 'User Profile',
            ),
          ],
        ),
      ),
    );
  }

  /// Build navigation icon with proper sizing for educational context
  /// 56dp touch targets for younger users and varying motor skills
  Widget _buildIcon(IconData icon, bool isActive) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Icon(icon, size: 28),
    );
  }
}
