/// Centralized application strings and hardcoded prototype constants.
abstract final class AppStrings {
  static const String appName = 'FleetView';
  static const String appTagline = 'Operations & User Insights';

  // Hardcoded prototype credentials
  static const String validEmail = 'admin@gmail.com';
  static const String validPassword = 'Admin@123';

  // Login Screen
  static const String loginWelcomeTitle = 'Welcome Back';
  static const String loginWelcomeSubtitle =
      'Sign in to manage users, tasks, and real-time operations.';
  static const String emailLabel = 'Email ID or Username';
  static const String emailHint = 'admin@gmail.com';
  static const String passwordLabel = 'Password';
  static const String passwordHint = 'Enter your password';
  static const String rememberMe = 'Remember me';
  static const String forgotPassword = 'Forgot Password?';
  static const String loginButton = 'Sign In';
  static const String emptyEmailError = 'Please enter your email or username.';
  static const String emptyPasswordError = 'Please enter your password.';
  static const String invalidCredentialsError =
      'Invalid email or password. Please check your credentials and try again.';

  // Home Dashboard
  static const String greeting = 'Good Morning, Admin';
  static const String overviewTitle = 'Overview';
  static const String quickActionsTitle = 'Quick Actions';
  static const String recentActivitiesTitle = 'Recent Activities';
  static const String seeAll = 'See All';

  // Navigation Tabs
  static const String tabHome = 'Home';
  static const String tabMis = 'MIS';
  static const String tabActivity = 'Activity';
  static const String tabProfile = 'Profile';
  static const String tabSettings = 'Settings';

  // Session / Logout
  static const String logoutTitle = 'Sign Out';
  static const String logoutMessage =
      'Are you sure you want to sign out of your FleetView admin session?';
  static const String cancel = 'Cancel';
  static const String confirm = 'Sign Out';
}
