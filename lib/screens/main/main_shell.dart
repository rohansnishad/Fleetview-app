import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../widgets/custom_bottom_navigation.dart';
import '../home/home_screen.dart';
import '../mis/mis_screen.dart';
import '../profile/profile_screen.dart';
import '../settings/settings_screen.dart';

/// Root shell after authentication hosting Home, MIS, Profile, and Settings tabs.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  void _selectTab(int index) {
    if (index == _currentIndex) return;
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _currentIndex != 0) {
          setState(() => _currentIndex = 0);
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: IndexedStack(
          index: _currentIndex,
          children: [
            HomeScreen(onSelectTab: _selectTab),
            const MisScreen(),
            const ProfileScreen(),
            const SettingsScreen(),
          ],
        ),
        bottomNavigationBar: CustomBottomNavigation(
          currentIndex: _currentIndex,
          onTap: _selectTab,
        ),
      ),
    );
  }
}
