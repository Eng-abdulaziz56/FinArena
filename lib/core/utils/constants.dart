class AppConstants {
  // App Information
  static const String appName = 'Financial Education';
  static const String appVersion = '1.0.0';
  
  // Storage Keys
  static const String themeKey = 'theme_mode';
  static const String userKey = 'user_data';
  static const String progressKey = 'user_progress';
  static const String settingsKey = 'app_settings';
  
  // API Endpoints (if needed later)
  static const String baseUrl = 'https://api.financialeducation.com';
  static const String loginEndpoint = '/auth/login';
  static const String registerEndpoint = '/auth/register';
  static const String lessonsEndpoint = '/lessons';
  static const String quizEndpoint = '/quiz';
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
  
  // Sizes
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double defaultRadius = 12.0;
  static const double smallRadius = 8.0;
  static const double largeRadius = 16.0;
  
  // Financial Education Categories
  static const List<String> categories = [
    'Budgeting',
    'Saving',
    'Investing',
    'Credit & Debt',
    'Insurance',
    'Taxes',
    'Retirement',
    'Real Estate',
  ];
  
  // Quiz Types
  static const List<String> quizTypes = [
    'Multiple Choice',
    'True/False',
    'Fill in the Blank',
    'Matching',
  ];
  
  // Achievement Types
  static const List<String> achievementTypes = [
    'First Lesson',
    'Quiz Master',
    'Streak Keeper',
    'Knowledge Seeker',
    'Financial Guru',
  ];
}